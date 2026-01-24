#!/bin/bash

# Ambil kapasitas baterai saat ini
BATTERY_LEVEL=$(cat /sys/class/power_supply/BAT0/capacity)
# Cek apakah sedang di-charge (Charging/Discharging)
BATTERY_STATUS=$(cat /sys/class/power_supply/BAT0/status)

# Jika baterai di bawah 10% dan tidak sedang di-charge
if [ "$BATTERY_LEVEL" -le 10 ] && [ "$BATTERY_STATUS" == "Discharging" ]; then
    notify-send -u critical "Baterai Lemah!" "Level baterai tinggal $BATTERY_LEVEL%."
fi
