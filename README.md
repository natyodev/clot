# Clot

Clot finds what is blocking your drive. It shows what is filling a disk and lets you safely move it to the Recycle Bin, or the Trash on a Mac.

It is a native desktop app written in [Blood](https://github.com/anomalyco/blood), for Windows and Mac. It is at an early stage: today it maps what fills your main drive, or any folder you choose. A right-click on an item opens a menu that can move it to the Recycle Bin or the Trash, or uninstall the app or game it belongs to. Pull over the map or the list to pick several at once. Clot always asks first, and deletes nothing for good but what is in the bin, when you empty it from Clot. On Windows it asks for administrator rights as it opens, because only then can it read a whole drive in seconds. Without them it still works, more slowly.

## Build and test

```sh
blood test
blood build clot.main -o clot
```

Add `--opt z --lto full` for the build people download. It is about a fifth smaller and scans as fast.

On Windows, link that build with `/subsystem:windows /entry:mainCRTStartup`, or a console opens beside the window. `clot --list` then prints only into a file or a pipe, such as `clot --list C:\ | more`.

On a Mac, `packaging/mac/package.sh` builds `build/Clot.app` and `build/Clot.dmg`. They are signed for that Mac only: other Macs warn about them until they are signed with a paid Apple Developer account and checked by Apple.

`clot` opens the window. `clot --list FOLDER` prints the biggest folders instead.

## Where things are

- `src/main.blood` starts Clot: it opens the window or runs `--list`.
- `src/core/` is shared by every system: scanning, the folder tree, the biggest apps and folders, file types and sizes, what may go to the Recycle Bin, and which app an item belongs to.
- `src/app/` is the window, also shared by every system.
- `assets/clot.ico` is the icon. On Windows it has to be linked in as icon number 1.
- `src/windows/` is only for Windows: listing folders quickly, reading an NTFS drive's file table, right-clicks, File Explorer, the Recycle Bin and uninstallers.
- `src/mac/` is only for Macs: listing folders quickly, reading the list macOS keeps of everything on a drive, right-clicks, Finder and the Trash.
- `packaging/mac/` turns the program into an app and a disk image.

Tests sit beside the code they test, in files ending in `_tests.blood`.

## Keys

Ctrl+O, or Cmd+O on a Mac, chooses a folder, F5 scans again, Backspace goes up a folder and Escape clears the selection. Double-click a folder on the map to zoom in. The right mouse button, the Menu key and Shift+F10 open the menu of an item.
