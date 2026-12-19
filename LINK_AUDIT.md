# Documentation Link Audit

Audit date: 2026-12-19. This covers every link and embedded image in the five Markdown files:
`docs/readme.md`, `docs/cookbook.md`, `docs/Demos.md`, `docs/call reference.md` and `DemoPrograms/readme.md`.

**Result:** all 815 links that point inside the repo now resolve, anchors included, and none are broken.
All remote screenshots used by the docs are now stored in the repo, and the videos were converted to GIF.
31 external URLs remain, and you've approved keeping them (see Section 3). None are images. Most are web links that need a content decision; 3 are code samples or placeholders. Each is listed in [Section 3](#3-work-still-required-needs-your-decision-or-new-content).

---

## 1. What was wrong with commit `580e13b9` (Copilot)

| Problem | Where | Fixed? |
| --- | --- | --- |
| Deleted the link from 11 demo headings, even though every one of those `.py` files is in `DemoPrograms/` | `Demos.md` (Conways Game of Life, Days Until Date, FedEx, Make Windows Shortcut, Matplotlib, Multithreaded Logging, PIL Rounded Rectangle Buttons, PIL Toggle Button, Pong, pyfiglet, Uno) | ✅ Restored as local links |
| Pointed `Demo_Media_Player_VLC_Based.py` at the wrong program (`Demo_Media_Player.py`) | `Demos.md` | ✅ |
| Replaced 6 Demo Browser screenshots with **different** images. The originals were already in `docs/images/for_cookbook/`, but their names contain spaces. `Project_Browser_In_Use.jpg` was used three times. | `cookbook.md` "Setup the Demo Browser" and "Verbose Mode" | ✅ Original images restored. I checked each one against the text: the DarkGrey13 theme, "Use Advanced Interface", "Show only first match" and so on all match. |
| Added **new** external links to `docs.pysimplegui.com`, which is a different (v5) documentation site | `readme.md`, `cookbook.md` ×2 | ✅ Now point to `call reference.md` |
| Left the remote logo and ~40 remote images in place, even though identical copies are in the repo | `readme.md`, `cookbook.md`, `call reference.md` | ✅ |
| Removed the "Japanese" readme link instead of fixing it | `readme.md` | ⚠️ There's no translation in the repo. See 3.9. |

---

## 2. What was fixed (in the working tree, not yet committed)

### `docs/Demos.md`
- **All 298 headings** now link to `../DemoPrograms/<file>`. Every one of those files exists.
- **7 wrong headings from the original PySimpleGUI repo corrected.** In each case the heading named one demo but the screenshot showed a different one, and that other demo is in the repo:

  | Line | Was | Now |
  | --- | --- | --- |
  | 313 | Demo_Focus_Navigation_Using_Arrow_Keys.py | Demo_Fonts_Using_pyglet.py |
  | 352 | Demo_Google_TTS.py | Demo_Graph_FourierTransform.py |
  | 397 | Demo_Image_Elem_Splash_Screen.py | Demo_Image_Resize_and_Base64_Encode.pyw |
  | 535 | Demo_Menubar_Custom.py | Demo_Menubar_Custom_and_Traditional.py |
  | 784 | Demo_Table_Element.py | Demo_Table_Element_Header_or_Cell_Clicks.py |
  | 868 | Demo_User_Settings_Class.py | Demo_User_Settings_Class_Remember_Input_and_Combo.py |
  | 892 | Demo_Window_Relative_Location.py | Demo_YouTube_Intro.py |

- **All 298 screenshots are now local.** 192 come from `docs/images/for_demo_screenshots/` (a `.gif` is used where the original was a video and a local GIF exists). The tag is now `<img … width="400">` because GitHub strips the old `style="width:400px"`. The other 106 (45 images and 61 `.mp4` videos) were downloaded from `PySimpleGUI/PySimpleGUI-Screenshots` into the same folder under their original names.
  - ✅ The 56 videos that remained after the orphan entries were deleted were **converted to GIF** (480 px wide, 8 fps, full length; 26 MB in total, the largest 2.2 MB). They now animate on github.com too. The `.mp4` files were not kept.

### `docs/readme.md`
- The logo plus 40 `raw.githubusercontent.com/PySimpleGUI/...` image links now point to `images/for_readme/…`. Every one is **byte-identical** to the remote file (checked by SHA-256).
- 9 root-absolute paths (`/docs/images/…`) changed to relative paths (`images/…`). They're the same files, but relative paths also work outside GitHub and VS Code.
- The 2 empty `<a href="">` around the theme images now point to the local image.
- "call reference documentation" now links to `call reference.md`, and "demo programs" to `../DemoPrograms/`.

### `docs/cookbook.md`
- Logo is now local.
- 6 Demo Browser screenshots restored (see section 1).
- `demo_loader.jpg` is byte-identical to the remote file, so its link is now local.
- 12 more remote screenshots replaced with **local screenshots of the same demo** (it's the same window, but a different capture, so the theme or colours may differ):
  ThemePreview (theme explosion), Theme Browser, Collapsible Sections, one_line_progress_meter, Columns, Canvas, Graph drawing, Keypad, Matplotlib two windows, Button States (time tracker), Floating toolbar, Desktop timer.
  *I compared every candidate side by side. I rejected the ones where the local image didn't match the recipe code or text (callback, menus/tear-off, tabs, password, ML front-end, animated Matplotlib, and others).*
- 4 links to "Demos.PySimpleGUI.org/.com" now point to `../DemoPrograms/`.
- 3 links to documentation now point to the matching heading in `call reference.md`: element call reference, `#layout-helper-funcs` (the old readthedocs link was 404), and both User Settings API sections. To make this work, the wording "at the end of the main documentation" / "section in the main documentation" was adjusted slightly.

- **71 more screenshots** that were hosted on `user-images.githubusercontent.com` have been downloaded into `docs/images/for_cookbook/` under their original names, and the links now point there. Two URLs were left unchanged on purpose because they're inside code samples: line 817 (an example of what GitHub generates) and line 3537 (a comment in a Python sample).

### `docs/call reference.md`
- Logo is now local.

### How it was verified
- A script resolved every relative link and image (URL-decoded, relative to the file it's in) and checked each `#anchor` against GitHub-style heading slugs. The result was **751 OK and 0 broken**; after the gallery additions in 3.11 it is **815 OK and 0 broken**. I also fed it known-bad links to confirm it catches missing files and anchors.
- Every downloaded file was checked to be a real image or video (5 GIF, 65 JPEG, 45 PNG, 61 MP4), not an error page. No existing file was overwritten.
- Before the media was downloaded, the then-remaining 211 external URLs were tested. All currently respond, except `icons.iconarchive.com/…Letter-X-icon.png` (404).
- No `.py` file, image or other non-Markdown file was changed. The edits were exact-string replacements that fail if anything doesn't match.

---

## 3. Work still required (needs your decision or new content)

> **Decision, 2026-12-19:** the reasonable external links stay. That covers 3.2, 3.3, 3.4 and 3.5 below, plus the "GitHub Issue Technique" example in 3.6. On that date every remaining external URL was re-tested and returned HTTP 200. The only dead one, the iconarchive "Letter-X" icon at cookbook line 991, was replaced with a short note. External URLs now: 31.
> 3.7–3.10 have been done since then. Only 3.11 (optional) remains.

There's no local replacement for these. Each row says what's needed. I haven't changed them, because removing or rewriting them is a content decision for you, and you asked that external links need your approval.

### 3.1 Udemy promo box and Google Fonts — ✅ DONE (deleted)
Removed from the top of `cookbook.md` and `call reference.md`. The logo and heading were kept.

### 3.2 Upstream PySimpleGUI web resources — ✅ kept (approved 2026-12-19)
| File : line | Link | Suggested change |
| --- | --- | --- |
| cookbook 46, 414; readme 532 | `www.PySimpleGUI.org` ("main documentation") | The main docs aren't in this repo. Point to `call reference.md` + `cookbook.md`, or add a copy of the main docs. |
| cookbook 75, 77, 1062 | Trinket (`Trinket.PySimpleGUI.org`, `pysimplegui.trinket.io`) | Remove the "Trinket" section, or point to the local demo (e.g. `Demo_Buttons_Base64_Simple.py` for line 1062). |
| cookbook 81, 83 | `repl.it/@PySimpleGUI` | Remove the "Repl.it" section. |
| DemoPrograms/readme 84, 98 | `eCookbook.PySimpleGUI.org` (Trinket) | Remove "Running Demos Online" / "Trinket", or reword. |
| cookbook 494 | `www.PySimpleGUI.com` + `download_demos.jpg` | The demos are already in this repo. Rewrite "Download the Repo and Demos" as "run `bash script.sh`" (see 3.8). |
| readme 538, 558 | `Issues.PySimpleGUI.org`, upstream "new issue" form | The upstream project doesn't support v4/GPL. Point to **this fork's** Issues page (external, needs approval) or remove the Support/Contributing paragraphs. |

### 3.3 psgcompiler — ✅ kept (approved)
readme 524 and cookbook 4639 link to `github.com/PySimpleGUI/psgcompiler`, a separate project. The local screenshot `images/for_docs/psgcompiler.jpg` is fine. Options: approve the link, or replace it with plain PyInstaller instructions.

### 3.4 Contributor credits — ✅ kept (approved)
readme 562, 564 have 11 links to GitHub profiles (`@Chr0nicT`, `@jason990420`, `@snaiel`, `@PySimpleGUI`, `@M4cs`, `@israel-dryer`, `@okajun35`, `@nngogol`). They're credit for the original authors, so I'd keep them.

### 3.5 Icon-finding links — ✅ kept (approved; the dead iconarchive link was replaced with a note)
cookbook 1016 (savedelete.com), 1018 (Bing search), 1021 (iconarchive, **404**). One option is to point to the local `docs/images/ButtonGraphics/` and `docs/images/emojis/` folders as the "find your graphic" source.

### 3.6 Cookbook screenshots — ✅ DONE (stored locally)
All 71 are now in `docs/images/for_cookbook/`. The only remaining items are in the section "The GitHub Issue Technique" (lines 817, 828, 834), which teaches how to embed GitHub-hosted images: line 817 is a code sample and 834 is a placeholder (`YourLinkToYourImage.jpg`). Either leave this section as it is or delete it, since this fork doesn't use that technique.

### 3.7 Demos.md screenshots — ✅ DONE
All local. The videos were converted to GIF (see section 2).

The 7 "orphan" entries were deleted, but 4 of them were later **restored under the correct heading**. Their screenshots showed demos that are in the repo under slightly different names: `Demo_Emoji_Toolbar_PIL.py`, `Demo_Matplotlib_Image_Elem_Spetrogram_Animated.py` and `…_Threaded.py` (the filename is misspelled upstream), and `Demo_System_Tray_Icon_psgtray_No_Window.py`. Their media was downloaded again, and the 2 videos were converted to GIF. The other 3 (`Demo_Graph_Elem_Image_Viewer`, `…_No_PIL`, `Demo_OpenCV_Webcam_Simple`) have no demo in the repo and stay deleted.

43 entries still used `style="width:400px;"`, which GitHub strips. They now use `width="400"` like the rest.

### 3.8 Instructions written for the original project — ✅ DONE
- Cookbook: "Downloading the PySimpleGUI Demo Programs" (which said `pip install psgdemos` or download the upstream ZIP) is now "Getting the PySimpleGUI Demo Programs", with Codespace (`bash start.sh` + port 6080) and own-computer instructions. The intro now links to the recipe.
- readme "Jump Start" and the `DemoPrograms/readme.md` install sections were rewritten the same way.
- The claims about Demo Programs folders "for each port" were removed. This repo only has the tkinter port.

### 3.9 Japanese readme — ✅ DONE
The sentence was removed. The credit to @okajun35 for helping with the Japanese readme (line 564) was kept as part of the approved credits.

### 3.10 Screenshots retaken — ✅ DONE
These were retaken in the new Codespace desktop: `Demo_Desktop_Widget_CPU_Dashboard`, `…_CPU_Grid_Of_Gauges`, `…_CPU_Top_Processes`, `…_psutil_Dashboard`, `…_Weather` (now its setup window, because it needs an API key) and `Demo_Machine_Learning` (now the real front-end window). A pulsing CPU load was run during the captures so the graphs show activity.
Two demos were also **fixed in code** and then retaken:
- `DemoPrograms/Demo_Media_Player.py`: the buttons had no images, and their text was the same colour as the background, so they were invisible. They now use the PNGs in `docs/images/ButtonGraphics/`, found relative to the script, and the text is readable on the light background.
- `DemoPrograms/Demo_Desktop_Widget_CPU_Top_Processes.py`: every process showed 0.00%. Same-name processes overwrote each other; the busiest process was always deleted (it assumed Windows' idle process was first); values were divided by 10; and a lazy iterator was passed between threads. It now measures in the background thread, adds up same-name processes, skips the idle process by name, and shows each process as a % of the whole machine, matching the total.

### 3.11 Unused screenshots — ✅ DONE
55 files in `docs/images/for_demo_screenshots/` weren't referenced anywhere. Each one was viewed and compared with the demo code (window titles and layout):
- **Added to `Demos.md` (27 files, 31 new entries; the gallery now has 322 entries):** `Demo_Chatterbot` and `Demo_Chatterbot_With_TTS` (both use the With_TTS image, since they share the same windows), `Demo_Cursors` (from `Demo_Cursor_Changed_To_Hand.gif`, renamed), `Demo_Debugger_ImWatchingYou`, `Demo_Design_Pattern_Multiple_Windows_OLD METHOD`, `Demo_Design_Patterns`, `Demo_Desktop_Widget_Timer_Using_Window_Timers` (from `Demo_Timer.png`, renamed), `Demo_Email_Send`, `Demo_GitHub_File_Copier`, `Demo_GoodColors_2`, `Demo_Graph_Ball_Game`, `Demo_Graph_pymunk_2D_Graphics` (cropped from 1918 px wide to the window), `Demo_HowDoI`, `Demo_IP_Address_Entry`, `Demo_Image_Viewer_Thumbnails`, `Demo_Keyboard_ENTER_Presses_Button`, `Demo_Layout_Generation`, `Demo_Machine_Learning`, `Demo_Matplotlib_Grid_of_Graphs_Using_PIL`, `Demo_OpenCV_Webcam_Minimal`, `Demo_Pi_LEDs`, `Demo_Reddit_Search`, `Demo_Save_Window_As_Image`, `Demo_Script_Parameters`, `Demo_Stdout`, `Demo_User_Settings_Remember_Input_and_Combo` and `Demo_Youtube-dl_Frontend`. The animated `Demo_Button_Toggle.gif` was added to the existing Button_Toggle entry, plus the 4 restored entries from 3.7.
- **Deleted (28 files):**
  - No matching demo in the repo: `Demo_All_Widgets`, `Demo_Change_Submits_InputText`, `Demo_Color`, `Demo_Desktop_Widget_RAM_Used` and `ping.png` (`ping.py` is a helper module).
  - Duplicates, where the demo already has a better gallery image: `Demo_Pi_Robotics` (= Buttons_Realtime), `Demo_Cursor_Changed_To_Hand.png` (a still frame of the GIF), `Demo_Chatterbot.png`, `Demo_Conways_Game_of_Life.png`, the old `.gif` captures of `Desktop_Widget_CPU_Dashboard/Gauge/Grid_Of_Gauges/Square/Top_Processes/Timer/psutil_Dashboard`, `Demo_Event_Binding.png`, `Demo_Graph_Noise.png`, `Demo_Multithreaded_Different_Threads.png`, `Demo_Pong.png` and `Demo_PyGame_Snake_Game.png`.
  - Blank or not useful: `Demo_Desktop_Widget_Email_Notification` ("Reading…" on an empty window), `Demo_Graph_Elem_Image_Album` (only the folder prompt), `Demo_Graph_Element` (an empty black canvas), `Demo_Graph_pymunk_Desktop_Balls` (the button bar only, without the balls), `Demo_LED_Clock_Weather` (no data and cluttered with desktop icons; its DarkSky API is shut down), `Demo_PyCharm_Launcher` (a solid black square) and `Demo_Ping_Line_Graph` (an empty graph).
- Afterwards, no file in `docs/images/for_demo_screenshots/` is unreferenced.

---

## 4. Summary of remaining work

| # | Task | Type | Size |
| --- | --- | --- | --- |
| 1 | ~~Delete the Udemy/Google-Fonts promo block~~ | ✅ Done | — |
| 2 | Rewrite the upstream-website, Trinket, repl.it and Issues references for this fork | Content | Small–Medium |
| 3 | Decide on psgcompiler and contributor links | Approval | Trivial |
| 4 | Replace the icon-search paragraph | Content | Small |
| 5 | ~~Store 71 cookbook screenshots locally~~ | ✅ Done | — |
| 6 | ~~Store 106 demo screenshots locally, delete 7 orphan entries, convert the videos to GIF~~ | ✅ Done | — |
| 6a | ~~Unused screenshots: add 31 gallery entries, delete 28 files~~ | ✅ Done | — |
| 7 | ~~Rewrite the "download demos" instructions for this fork~~ | ✅ Done | — |
| 8 | ~~Retake the poor screenshots~~ | ✅ Done | — |
