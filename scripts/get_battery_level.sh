#!/usr/bin/env bash

if [ "$HOSTNAME" = "LT1" ]; then
  cat /sys/class/power_supply/BAT0/capacity
fi


