#!/usr/bin/env python
import sys
sys.path.append("../lib")
import os
import PySimpleGUI as sg

#
# An Async Demonstration of a media player
# Uses button images for a super snazzy look
# See how it looks here: ../docs/images/for_cookbook/media_player.jpg
#

# The button images are in this repo's docs/images/ButtonGraphics folder.
# The path is built from this file's location so the demo works from any folder.
IMAGE_FOLDER = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'docs', 'images', 'ButtonGraphics')


def MediaPlayerGUI():
    background = '#F0F0F0'
    sg.theme('Default1')
    # Set the backgrounds the same as the background on the buttons
    sg.set_options(background_color=background,
                   element_background_color=background,
                   text_element_background_color=background)

    def ImageButton(image_name, key):
        return sg.Button('', button_color=(background, background),
                         image_filename=os.path.join(IMAGE_FOLDER, image_name),
                         image_subsample=2, border_width=0, key=key, tooltip=key)

    # define layout of the rows
    layout = [[sg.Text('Media File Player', font=("Helvetica", 25))],
              [sg.Text('', size=(15, 2), font=("Helvetica", 14), key='output')],
              [ImageButton('Restart.png', key='Restart Song'), sg.Text(' ' * 2),
               ImageButton('Pause.png', key='Pause'), sg.Text(' ' * 2),
               ImageButton('Next.png', key='Next'), sg.Text(' ' * 2),
               sg.Text(' ' * 2), ImageButton('Exit.png', key='Exit')],
              ]

    window = sg.Window('Media File Player', layout,
                       default_element_size=(20, 1),
                       font=("Helvetica", 25))

    while True:
        event, values = window.read(timeout=100)
        if event == 'Exit' or event == sg.WIN_CLOSED:
            break
        # If a button was pressed, display it on the GUI by updating the text element
        if event != sg.TIMEOUT_KEY:
            window['output'].update(event)

    window.close()


MediaPlayerGUI()
