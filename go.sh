#!/bin/bash
./st -g 80x25 -t ITS -f "Liberation Mono:pixelsize=18:antialias=true:autohint=true" -e ./goshell.sh 2>"$HOME/.cache/st-its.log" &
