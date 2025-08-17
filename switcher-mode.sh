#!/bin/bash

clear

echo -e "\e[1;32mTool developed by: Eng. Majid Omar Alkhtatbeh\e[0m"
sleep 1

echo -e "\n\e[1;36m🔐 Please enter your password to proceed with system changes...\e[0m"
sudo -v
sleep 1

echo -e "\e[1;31m╔════════════════════════════════════════════════════════════╗\e[0m"
echo -e "\e[1;31m║\e[0m\e[1;97m        Welcome to the WiFi Mode Switcher Tool              \e[0m\e[1;31m║\e[0m"
echo -e "\e[1;31m║\e[0m\e[1;97m        Created with ❤ by \e[1;32mEng. Majid Omar Alkhtatbeh\e[0m\e[1;31m         ║\e[0m"
echo -e "\e[1;31m╚════════════════════════════════════════════════════════════╝\e[0m"
sleep 1

echo -e "\n\e[1;36mChoose WiFi Mode:\e[0m"
echo -e "\e[1;33m[1]\e[0m Enable Monitor Mode"
echo -e "\e[1;33m[2]\e[0m Enable Managed Mode"
read -p $'\e[1;36mEnter your choice (1 or 2): \e[0m' choice

echo -e "\n\e[1;33m[ BEFORE ]\e[0m"
iwconfig 2>/dev/null | sed -E \
-e 's/\b(wlan0mon)\b/\x1b[1;32m\1\x1b[0m/g' \
-e 's/\b(wlan0)\b/\x1b[1;32m\1\x1b[0m/g' \
-e 's/\b(Mode:[A-Za-z]+)\b/\x1b[1;32m\1\x1b[0m/g'
sleep 1

if [[ "$choice" == "1" ]]; then
    echo -e "\n\e[1;35mSwitching to Monitor Mode...\e[0m"
    sudo ip link set wlan0 down
    sudo ip link set wlan0 name wlan0mon
    sudo ip link set wlan0mon up
    sudo airmon-ng start wlan0mon
    echo -e "\n\e[1;32m✔ Success! Your WiFi card is now in monitor mode.\e[0m"

elif [[ "$choice" == "2" ]]; then
    echo -e "\n\e[1;35mSwitching to Managed Mode...\e[0m"
    sudo airmon-ng stop wlan0mon
    sudo ip link set wlan0mon down
    sudo ip link set wlan0mon name wlan0
    sudo ip link set wlan0 up
    echo -e "\n\e[1;32m✔ Success! Your WiFi card is now in managed mode.\e[0m"

else
    echo -e "\e[1;31mInvalid choice. Please run the script again.\e[0m"
    exit 1
fi

read -p $'\n\e[1;36mPress Enter to continue and view the updated WiFi status...\e[0m'
echo -e "\n\e[1;33m[ AFTER ]\e[0m"
iwconfig 2>/dev/null | sed -E \
-e 's/\b(wlan0mon)\b/\x1b[1;34m\1\x1b[0m/g' \
-e 's/\b(wlan0)\b/\x1b[1;34m\1\x1b[0m/g' \
-e 's/\b(Mode:[A-Za-z]+)\b/\x1b[1;34m\1\x1b[0m/g'
sleep 1

echo -e "\n\e[1;34m-------------------------------------------------------------\e[0m"
echo -e "\e[1;97mTool developed by:\e[0m \e[1;32mEng. Majid Omar Alkhtatbeh\e[0m"
echo -e "\e[1;34m-------------------------------------------------------------\e[0m"
