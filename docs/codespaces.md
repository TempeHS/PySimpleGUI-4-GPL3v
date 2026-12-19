# Codespaces GUI Desktop

A Codespace is a computer in the cloud with **no screen**. PySimpleGUI programs open windows, so this Codespace has a **virtual desktop** you view in a browser tab. Use it to build, run and test your own GUI programs.

## Quick start

1. Open this repo in a Codespace. The first build takes a few minutes.
2. Open the **Ports** tab, find **6080 (noVNC GUI Desktop)** and click the globe icon (*Open in Browser*). Keep this tab open while you work.
3. Run a program. Its window appears on the desktop:

    ```bash
    bash start.sh                  # the Demo Program Browser
    bash start.sh main.py          # the simple example in main.py
    bash start.sh my_app.py        # your own program
    ```

    The VS Code **Run** button (▷), **F5** to debug, and `python my_app.py` in a terminal also show their windows on the desktop.

4. To stop a program, close its window or press **Ctrl + C** in the terminal.

## Writing your own program

`import PySimpleGUI as sg` works in any folder, because the Codespace adds `lib/` to `PYTHONPATH`. Start from [main.py](../main.py) or copy a program from [DemoPrograms](../DemoPrograms/).

```python
import PySimpleGUI as sg

layout = [[sg.Text("What's your name?")], [sg.Input()], [sg.Button("Ok")]]
window = sg.Window("My App", layout)
event, values = window.read()
window.close()
```

> [!TIP]
> To debug, set a breakpoint and press **F5**, then choose **Python: Current File (GUI desktop)**. The program runs from its own folder, so it finds files next to it, such as images.

## How it works

```mermaid
flowchart LR
    A[Your program] --> B[Virtual screen<br/>Xvfb :99]
    B --> C[Window manager<br/>fluxbox]
    C --> D[Screen sharing<br/>x11vnc]
    D --> E[Web viewer<br/>noVNC]
    E --> F[Your browser<br/>port 6080]
```

| File | Purpose |
| --- | --- |
| `.devcontainer/devcontainer.json` | Codespace definition: Python 3.13, port 6080, `DISPLAY=:99`, `PYTHONPATH=lib`, VS Code settings and extensions |
| `.devcontainer/postCreate.sh` | Runs once when the Codespace is built: installs the desktop and `requirements_demo.txt` |
| `.devcontainer/postStart.sh` | Runs every time the Codespace starts: starts the desktop (log: `/tmp/novnc-desktop.log`) |
| `.devcontainer/desktop.sh` | Installs anything missing, then starts each part of the desktop that isn't running |
| `.vscode/launch.json` | The **F5** debug setup for GUI programs |
| `start.sh` | Makes sure the desktop is running, then runs a program on it |

## Common problems

| Problem | Fix |
| --- | --- |
| Port 6080 isn't in the Ports tab, or the page won't load | Run `bash .devcontainer/desktop.sh`. It is safe to run at any time. |
| The page says "Disconnected" | Refresh the browser tab. |
| `No module named 'PySimpleGUI'` or `couldn't connect to display` | This Codespace was made before the desktop setup was added. Run **Codespaces: Rebuild Container** from the Command Palette (Ctrl + Shift + P) once. Until then, `bash start.sh my_app.py` still works. |
| Typing doesn't reach the window | Click inside the window on the desktop first. |
| A demo says a module is missing | Run `python -m pip install -r requirements_demo.txt`. Some demos need things a Codespace doesn't have, such as a webcam, sound or an API key. |
