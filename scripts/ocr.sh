#!/bin/bash

_date=$(date +%Y-%m-%d_%H-%M-%S)
imagename=image_$_date
outputfilename=output_$_date

screen=$(samurai-select -A)

if [ ! $? = 0 ]; then
  exit;
fi

grim -g "$screen" ~/.cache/ocr-script/$imagename

target=$(zenity --question --switch --text="Choose The LANG" \
               --extra-button="eng"\
               --extra-button="ara"\
               --extra-button="ara,eng")

if [ $target = "" ]; then
  exit;
fi

tesseract ~/.cache/ocr-script/$imagename ~/.cache/ocr-script/$outputfilename -l $target

cat ~/.cache/ocr-script/$outputfilename.txt | wl-copy

rm -rf ~/.cache/ocr-script/*
