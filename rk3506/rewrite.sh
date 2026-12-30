#!/bin/bash

IMG_FILE="${1:-factory.img}"

echo "IMG: ${IMG_FILE}"

sudo ./rkdeveloptool db MiniLoaderAll.bin
sleep 2
#sudo ./rkdeveloptool wl 0x0 u-boot.bin
sudo ./rkdeveloptool ef
sudo ./rkdeveloptool wl 0x0 ${IMG_FILE} 1
sudo ./rkdeveloptool rd
