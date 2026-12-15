<!-- markdownlint-disable MD033 MD041 -->
<p align="center">
  <img src="docs/img/banner.png" alt="TykeTube" width="800">
</p>

<h3 align="center">YouTube on your Roku. Without the ads.</h3>

<p align="center">
  <a href="https://github.com/txkex/tyketube/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/txkex/tyketube?style=for-the-badge&color=b0000f&label=release"></a>
  <a href="https://txkex.github.io/tyketube/"><img alt="Website" src="https://img.shields.io/badge/website-txkex.github.io-1f1f1f?style=for-the-badge"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-AGPL--3.0-1f1f1f?style=for-the-badge"></a>
</p>

<p align="center">
  <a href="https://github.com/txkex/tyketube/releases/latest/download/TykeTube.zip"><b>⬇ Download TykeTube.zip</b></a>
  &nbsp;·&nbsp;
  <a href="#install">Install</a>
  &nbsp;·&nbsp;
  <a href="https://txkex.github.io/tyketube/">Website</a>
  &nbsp;·&nbsp;
  <a href="#credits">Credits</a>
</p>

<p align="center">
  <img src="docs/img/1-themes.jpg" alt="TykeTube home screen in four themes" width="800">
</p>

## Features

| | |
|---|---|
| 🚫 **No ads** | Videos just play. No pre-rolls, no banners. |
| ⏭️ **SponsorBlock** | Skips sponsor reads, intros and "like and subscribe" segments. |
| 🎵 **Music tab** | Recommended music, mixes and playlists in their own space. |
| 🎨 **Seven themes** | Midnight, Ocean, Aurora, Sunset, Northern Lights, Dreamy and Retrowave, with animated backgrounds. |
| 👍 **Likes & comments** | Likes, dislikes and comments right in the player. |
| 📱 **Phone remote & casting** | Cast from the YouTube app on your phone, or use your phone as a remote. |

## Screenshots

<table>
  <tr>
    <td><img src="docs/img/2-music.jpg" alt="Music tab"><p align="center">Music tab</p></td>
    <td><img src="docs/img/3-player.jpg" alt="Player"><p align="center">Player</p></td>
  </tr>
  <tr>
    <td><img src="docs/img/4-comments.jpg" alt="Comments"><p align="center">Comments</p></td>
    <td><img src="docs/img/6-settings-new.jpg" alt="Settings"><p align="center">Settings</p></td>
  </tr>
</table>

## Install

### Sideload (works now)

Your Roku can run one sideloaded app at a time.

1. **Turn on Developer Mode.** With the Roku remote, press **Home ×3, Up ×2, Right, Left, Right, Left, Right**. Write down the IP address it shows, accept the agreement, and set a password. The Roku restarts.
2. **Download** [`TykeTube.zip`](https://github.com/txkex/tyketube/releases/latest/download/TykeTube.zip) from the latest release. Don't unzip it.
3. On a computer on the same network, open `http://<your Roku's IP>` and sign in with user `rokudev` and the password you set.
4. Click **Upload**, choose `TykeTube.zip`, then click **Install with zip**.

TykeTube opens right away and stays on your home screen. To update, install the newer zip the same way.

### Roku Channel Store

TykeTube has been submitted to the Roku Channel Store. Once it's approved, add it with code **TYKETUBE** or at [my.roku.com/account/add/TYKETUBE](https://my.roku.com/account/add/TYKETUBE).

## Build it yourself

Needs Node.js and PowerShell.

```powershell
npm install
powershell -ExecutionPolicy Bypass -File build-tyketube.ps1
```

The app is written to `dist/TykeTube.zip`.

## Credits

TykeTube is a modified version of **[Playlet](https://github.com/iBicha/playlet)** by Brahim Hadriche. Almost all of the hard work is his, so please give Playlet a ⭐. Playlet's original README is in [PLAYLET-README.md](PLAYLET-README.md), and licence notes are in [NOTICE-TykeTube.md](NOTICE-TykeTube.md).

Made by [Tyke](https://github.com/txkex).

## Privacy & licence

- [Privacy policy](https://txkex.github.io/tyketube/privacy.html) · [Terms of use](https://txkex.github.io/tyketube/terms.html)
- Licensed under [AGPL-3.0](LICENSE), like Playlet.
- Not affiliated with, endorsed by or sponsored by YouTube or Google.
