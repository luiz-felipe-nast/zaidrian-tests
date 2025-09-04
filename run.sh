#!/bin/sh

mkdir -p apk/x86_64
apk fetch --recursive python3 alsa-utils -o apk/x86_64
apk index apk/x86_64/*.apk -o apk/x86_64/APKINDEX.tar.gz 

cp -rf apk apkovl
cd apkovl
tar --overwrite -czf ../custom.apkovl.tar.gz .
cd ..

xorriso -indev alpine.iso -outdev out/alpine.iso -blank as_needed -map custom.apkovl.tar.gz /custom.apkovl.tar.gz -boot_image any replay

