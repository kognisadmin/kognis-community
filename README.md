# Kognis Community

**Kognis is an AI analyst for your security alerts.** It reads the alerts from your security tools, works out which ones matter, and tells you what to do about them. The Community edition is free and runs on your own computer, so your data never leaves it.

Check out how Kognis Community triages an alert in 30 seconds:

https://github.com/user-attachments/assets/686bcc95-cc98-4965-892b-1d6f492e33cc

## Install in 3 steps (no technical skills needed)

**1. Install Docker Desktop (free).**
Kognis runs inside Docker Desktop. Download it for [Mac](https://docs.docker.com/desktop/setup/install/mac-install/) or [Windows](https://docs.docker.com/desktop/setup/install/windows-install/), install it like any other app, and open it once.

**2. Download Kognis.**
Go to the [latest release](../../releases/latest) and click **Kognis-Community.zip**. Unzip it anywhere, for example in your Documents folder.

**3. Double-click "Start Kognis".**
- **Mac:** double-click `Start Kognis.command`. The first time, macOS may say it's from an unidentified developer: right-click the file, choose **Open**, then **Open** again. You only need to do this once.
- **Windows:** double-click `Start Kognis.bat`. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**.

The first start takes a few minutes while Kognis downloads. Then your browser opens Kognis at **http://localhost:8000**.

**On Linux?** Install Docker Engine with the Compose plugin, unzip Kognis, open a terminal in the Kognis folder and run `sh "Start Kognis.command"`. Stop and update the same way with `Stop Kognis.command` and `Update Kognis.command`.

## Everyday use

| To... | Double-click |
| --- | --- |
| Open Kognis | `Start Kognis` |
| Shut it down (your data is kept) | `Stop Kognis` |
| Get the newest version | `Update Kognis` |

## What you need

- A Mac (Apple chip or Intel) or a Windows 10/11 PC
- 8 GB of memory and 10 GB of free disk space
- Internet for the first download

## Troubleshooting

- **"Docker Desktop isn't installed yet"**: do step 1, then try again.
- **It says it's taking longer than expected**: open Docker Desktop, wait until it says it's running, then double-click `Start Kognis` again.
- **Port 8000 is already in use**: open the `.env` file in the Kognis folder with a text editor, change `KOGNIS_PORT=8000` to `KOGNIS_PORT=8080`, save, and start again. Kognis is then at http://localhost:8080.
- Still stuck? [Open an issue](../../issues/new) and tell us what you see.

## Good to know

- Kognis only listens on your own computer. Nobody else on your network can reach it unless you change that. If you do, create your admin account first: until then, whoever opens Kognis first becomes its admin.
- Docker Desktop is free for personal use, education and small businesses. Larger companies need a [paid Docker plan](https://www.docker.com/pricing/).
- Need more than Community, such as automatic response, more connectors or support? See [getkognis.com](https://getkognis.com).

## Licence

The installer files in this repository are licensed under Apache 2.0. Kognis Community itself is covered by its own licence, shown in the app.
