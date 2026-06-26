#!/bin/bash

layout=$(i3-msg -t get_tree | jq -r '.. | objects | select(.focused==true).layout')

case "$layout" in
    splith) echo "[H]" ;;
    splitv) echo "[V]" ;;
    tabbed) echo "(T)" ;;
    stacked) echo "{S}" ;;
    *) echo "[?]" ;;
esac
