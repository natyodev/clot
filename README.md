# Clot

Clot finds what is blocking your drive. It shows what is filling a disk and lets you safely move it to the Recycle Bin.

It is a native desktop app written in [Blood](https://github.com/anomalyco/blood), for Windows and Mac. It is at an early stage: today it only scans a folder and prints the biggest ones.

## Build and test

```sh
blood test
blood build clot.main -o clot
```
