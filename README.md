# Clot

Clot finds what is blocking your drive. It shows what is filling a disk and lets you safely move it to the Recycle Bin.

It is a native desktop app written in [Blood](https://github.com/anomalyco/blood), for Windows and Mac. It is at an early stage: today it maps what fills your main Windows drive, or any folder you choose. It cannot delete anything yet.

## Build and test

```sh
blood test
blood build clot.main -o clot
```

`clot` opens the window. `clot --list FOLDER` prints the biggest folders instead.

## Where things are

- `src/main.blood` starts Clot: it opens the window or runs `--list`.
- `src/disk/` reads folders and drives.
- `src/results/` holds what a scan found: the folder tree, the biggest files, file types and sizes.
- `src/window/` is everything you see and click.

Tests sit beside the code they test, in files ending in `_tests.blood`.

## Keys

Ctrl+O chooses a folder, F5 scans again, Backspace goes up a folder and Escape clears the selection. Double-click a folder on the map to zoom in.
