# How the GUI Desktop in this Codespace Works

A Codespace is a computer in the cloud with **no screen**. PySimpleGUI programs open windows, so this Codespace gives them a **pretend screen** and streams it to your web browser.

```mermaid
flowchart LR
    A[Your program<br/>e.g. a Demo Program] --> B[Pretend screen<br/>Xvfb :99]
    B --> C[Window manager<br/>fluxbox]
    C --> D[Camera<br/>x11vnc]
    D --> E[Web page<br/>noVNC]
    E --> F[Your browser<br/>Port 6080]
```

| Step | Tool | What it does |
| --- | --- | --- |
| 1 | **Your program** | Any PySimpleGUI (tkinter) program. It draws its windows on display `:99`. |
| 2 | **Xvfb** | A pretend screen (1600 × 900) that exists only in memory. |
| 3 | **fluxbox** | A small window manager, so windows get title bars and can be moved, minimised and closed. |
| 4 | **x11vnc** | Films the pretend screen and shares it. |
| 5 | **noVNC** | Turns that into a web page. Port `6080` connects automatically. |

The desktop starts by itself every time the Codespace starts (`.devcontainer/postStart.sh`).

## How to use it

1. Run a program:

    ```bash
    bash start.sh                            # the Demo Program Browser
    bash start.sh main.py                    # the simple example in main.py
    bash start.sh DemoPrograms/Demo_Pong.py  # any other program
    ```

    `DISPLAY=:99` is set for the whole Codespace, so the VS Code **Run** button and `python something.py` in a terminal also show their windows on the desktop.
2. Open the **Ports** tab, find **6080 (noVNC GUI Desktop)**, and click the globe icon (*Open in Browser*).
3. To stop a program, close its window or press **Ctrl + C** in the terminal.

> [!NOTE]
> Run the Demo Programs from inside the `DemoPrograms` folder (`start.sh` does this for you), because they load PySimpleGUI from `../lib`.

## Files

| File | Purpose |
| --- | --- |
| `.devcontainer/devcontainer.json` | Codespace definition: Python 3.13 image, port 6080, `DISPLAY=:99`, VS Code settings and extensions |
| `.devcontainer/postCreate.sh` | Runs once: installs the desktop packages and `requirements_demo.txt` |
| `.devcontainer/postStart.sh` | Runs on every start: starts the desktop in the background (log: `/tmp/novnc-desktop.log`) |
| `.devcontainer/desktop.sh` | Installs anything that's missing, then starts each part that isn't already running |
| `start.sh` | Makes sure the desktop is running, then runs a program on it |
| `script.sh` | Older name for `start.sh` |

## Common problems

**Port 6080 isn't in the Ports tab, or the page doesn't load:** run `bash .devcontainer/desktop.sh`. It starts anything that's missing and is safe to run at any time.

**The page says "Disconnected":** refresh the browser tab. It reconnects by itself after a restart.

**Keyboard input goes to the wrong place:** click inside the window on the desktop first.

**A demo says a module is missing:** run `python -m pip install -r requirements_demo.txt`. Some demos need hardware or services a Codespace doesn't have, such as a webcam, sound or an API key.
