import os
import json
from google.oauth2.credentials import Credentials
from google.auth.transport.requests import Request
from googleapiclient.discovery import build
from googleapiclient.http import MediaFileUpload

APK_PATH = "build/app/outputs/flutter-apk/app-release.apk"
FOLDER_ID = os.environ["GOOGLE_DRIVE_FOLDER_ID"]
TOKEN_JSON = os.environ["GOOGLE_OAUTH_TOKEN"]

SCOPES = ["https://www.googleapis.com/auth/drive"]

credentials = Credentials.from_authorized_user_info(
    json.loads(TOKEN_JSON),
    SCOPES
)

if credentials.expired and credentials.refresh_token:
    credentials.refresh(Request())

drive = build("drive", "v3", credentials=credentials)

query = (
    f"'{FOLDER_ID}' in parents "
    "and name='app-release.apk' "
    "and trashed=false"
)

results = drive.files().list(
    q=query,
    fields="files(id,name,webViewLink)"
).execute()

files = results.get("files", [])

media = MediaFileUpload(
    APK_PATH,
    mimetype="application/vnd.android.package-archive",
    resumable=True
)

if files:
    file_id = files[0]["id"]

    uploaded = drive.files().update(
        fileId=file_id,
        media_body=media,
        fields="id,name,webViewLink"
    ).execute()

    print("Existing APK updated successfully!")

else:
    metadata = {
        "name": "app-release.apk",
        "parents": [FOLDER_ID]
    }

    uploaded = drive.files().create(
        body=metadata,
        media_body=media,
        fields="id,name,webViewLink"
    ).execute()

    print("New APK uploaded successfully!")

print("APK Link:", uploaded.get("webViewLink"))