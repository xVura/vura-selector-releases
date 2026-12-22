VURA SELECTOR for macOS (11 Big Sur or newer, Apple chip or Intel). Java is included.

INSTALLING
1. Unzip and drag "Vura Selector" to the Applications folder.
2. The app is not registered with Apple, so macOS blocks it the first time. Unblock it once:
   a) Double-click the app, press Done on the warning, then go to
      System Settings > Privacy & Security, scroll down and press "Open Anyway".
   b) Or open Terminal and paste:   xattr -cr "/Applications/Vura Selector.app"
   After that it opens normally. Shortcuts use Cmd instead of Ctrl.

WORKING WITH IT
- Drag the pack folder into the window. At the top: Hits / Unknown / Rejected / Duplicates / Sent.
  On the left: the genres (Tab = next genre). In the middle: the tracks. At the bottom: the
  spectrum; click it to play from that point.
- On the right there is an Explorer with your folders. Drag a track onto a folder or subfolder,
  or press Enter (active folder) or 1-9 (folder 1-9). The move happens in the background.
- Space plays the track from the chorus. F1 shows all the shortcuts.
- Everything you do is saved. Close the app anytime and pick up where you left off.
- The "lossless > MP3 320" switch converts FLAC, WAV and AIFF to MP3 320 kbps as you send them.
- "Finish the pack" moves the tracks you did not send to the Trash, if you want.
- "Find duplicates" (with the subscription) searches your whole library, or your Rekordbox,
  Traktor or Serato collection, for tracks you have more than once.

LANGUAGE
You choose it the first time you open the app. Change it anytime in Settings.

HELP
selector@vura.ro  -  phone / WhatsApp +40 771 017 646  -  or the chat icon at the top right.
The MP3 encoder is LAME (Java port "jump3r"), LGPL license, in the separate file app/lame.jar.

If it does not start, send us eroare.txt and pornire.txt from the hidden folder ~/.vura-selector
(in Finder: Cmd+Shift+G).
