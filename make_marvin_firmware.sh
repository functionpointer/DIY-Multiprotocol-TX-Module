#! /bin/bash

# mostly from .github folder

BOARD="multi4in1:STM32F1:multistm32f103cb:debug_option=none"
arduino-cli config init --additional-urls https://raw.githubusercontent.com/pascallanger/DIY-Multiprotocol-TX-Module-Boards/master/package_multi_4in1_board_index.json,https://raw.githubusercontent.com/pascallanger/DIY-Multiprotocol-TX-Module-Boards/devel/source/package_multi_4in1_board_devel_index.json
arduino-cli core update-index

if [[ "$BOARD" =~ ":avr:" ]]; then
  arduino-cli core install arduino:avr;
fi

if [[ "$BOARD" =~ "multi4in1-devel:avr" ]]; then
  arduino-cli core install multi4in1-devel:avr
elif [[ "$BOARD" =~ "multi4in1:avr" ]]; then
  arduino-cli core install multi4in1:avr
fi

if [[ "$BOARD" =~ "multi4in1-devel:STM32F1:" ]]; then
  arduino-cli core install multi4in1-devel:STM32F1
elif [[ "$BOARD" =~ "multi4in1:STM32F1:" ]]; then
  arduino-cli core install multi4in1:STM32F1
fi

export GITHUB_WORKSPACE=$(pwd)
chmod +x ${GITHUB_WORKSPACE}/buildroot/bin/*
echo "${GITHUB_WORKSPACE}/buildroot/bin" >> $GITHUB_PATH

mkdir ./build
mkdir ./binaries

source ./buildroot/bin/buildFunctions;  
          
# Get the version
getMultiVersion
echo "MULTI_VERSION=$(echo $MULTI_VERSION)" >> $GITHUB_ENV

buildMulti
