#!/bin/bash
# Replace Capacitor's default splash screens with the Progress logo
for f in $(find android/app/src/main/res -name 'splash*.png'); do
  w=$(identify -format %w "$f"); h=$(identify -format %h "$f")
  m=$(( (w<h?w:h)*32/100 ))
  convert -size ${w}x${h} xc:white \( logo-transparent-1024.png -resize ${m}x${m} \) -gravity center -composite "$f"
done
