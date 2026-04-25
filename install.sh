#!/usr/bin/env bash
# Repository: https://github.com/iMoloy/moy-sddm
green='\033[0;32m'
red='\033[0;31m'
bred='\033[1;31m'
cyan='\033[0;36m'
grey='\033[2;37m'
reset="\033[0m"

SHPATH=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
: ${THEMES_DIR:=/usr/share/sddm/themes}
: ${THEME_ID:=moy-sddm}

install_dependencies () {
    if ! command -v pacman &>/dev/null; then
        echo -e "\n${red}This Arch-only installer requires 'pacman'.${reset}"
        echo -e "Install dependencies manually on Arch with: ${cyan}sudo pacman -S --needed sddm qt6-svg qt6-virtualkeyboard qt6-multimedia-ffmpeg${reset}\n"
        return 1
    fi

    echo -e "${grey}Installing dependencies with 'pacman'...${reset}"
    sudo pacman -S --needed sddm qt6-svg qt6-virtualkeyboard qt6-multimedia-ffmpeg
}

copy_files () {
    echo -e "${grey}Copying files from '${SHPATH}/' to '${THEMES_DIR}/${THEME_ID}/'...${reset}"
    sudo mkdir -p ${THEMES_DIR}/${THEME_ID}
    sudo cp -rf "$SHPATH"/. ${THEMES_DIR}/${THEME_ID}/
}

copy_fonts () {
    echo -e "${grey}Copying fonts to '/usr/share/fonts/'...${reset}"
    sudo cp -r ${THEMES_DIR}/${THEME_ID}/fonts/{redhat,redhat-vf} /usr/share/fonts/
}

apply_theme () {
    echo -e "${grey}Editing '/etc/sddm.conf'...${reset}"
    if [[ -f /etc/sddm.conf ]]; then
        sudo cp -f /etc/sddm.conf /etc/sddm.conf.bkp
        echo -e "${green}Backup for SDDM config saved in '/etc/sddm.conf.bkp'${reset}"

        if grep -Pzq '\[Theme\]\nCurrent=' /etc/sddm.conf; then
            sudo sed -i "/^\[Theme\]$/{N;s/\(Current=\).*/\1${THEME_ID}/;}" /etc/sddm.conf
        else
            echo -e "\n[Theme]\nCurrent=${THEME_ID}" | sudo tee -a /etc/sddm.conf
        fi

        if ! grep -Pzq 'InputMethod=qtvirtualkeyboard' /etc/sddm.conf; then
            echo -e "\n[General]\nInputMethod=qtvirtualkeyboard" | sudo tee -a /etc/sddm.conf
        fi

        # "InputMethod" was supposed to automatically set "QT_IM_MODULE", but it doesn't, so we manually export it.
        if ! grep -Pzq "GreeterEnvironment=QML2_IMPORT_PATH=${THEMES_DIR}/${THEME_ID}/components/,QT_IM_MODULE=qtvirtualkeyboard" /etc/sddm.conf; then
            echo -e "\n[General]\nGreeterEnvironment=QML2_IMPORT_PATH=${THEMES_DIR}/${THEME_ID}/components/,QT_IM_MODULE=qtvirtualkeyboard" | sudo tee -a /etc/sddm.conf
        fi
    else
        echo -e "[Theme]\nCurrent=${THEME_ID}" | sudo tee -a /etc/sddm.conf
        echo -e "\n[General]\nInputMethod=qtvirtualkeyboard" | sudo tee -a /etc/sddm.conf
        echo -e "GreeterEnvironment=QML2_IMPORT_PATH=${THEMES_DIR}/${THEME_ID}/components/,QT_IM_MODULE=qtvirtualkeyboard" | sudo tee -a /etc/sddm.conf
    fi
}

install_dependencies &&
copy_files &&
copy_fonts &&
apply_theme &&
echo -e "\n${green} MOY SDDM successfully installed!${reset}"
