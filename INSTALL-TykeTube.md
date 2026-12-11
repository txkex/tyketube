# Install TykeTube on your Roku

File: `dist\TykeTube.zip`. Rebuild it with:

```powershell
powershell -ExecutionPolicy Bypass -File build-tyketube.ps1 -SkipWeb
```

## Option A: sideload (quickest, replaces your current dev app)

A Roku holds only one sideloaded app at a time.

1. Find the Roku's IP address: **Settings → Network → About**.
2. On your PC, open `http://<ROKU_IP>` in a browser and sign in as `rokudev` with the password you set when you turned on Developer Mode.
3. Click **Upload**, choose `dist\TykeTube.zip`, then click **Install with zip**.
4. TykeTube opens. It stays on the home screen as the "dev" channel.

To go back to your other app, upload that app's zip the same way.

## Option B: beta channel (keeps your dev slot free)

1. On the Developer Mode page above, choose **Packager**. Package the app and download the `.pkg`. The first time, run `genkey` over telnet port 8080 to create a signing key.
2. Go to developer.roku.com → **Manage channels → Add channel → Beta**. Upload the `.pkg`, add your Roku account email as a tester, and publish.
3. Open the invite link while signed in to your Roku account. The channel installs like a normal one.

Beta channels expire **120 days** after creation. When one expires, make a new beta channel.
