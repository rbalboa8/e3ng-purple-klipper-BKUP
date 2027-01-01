sudo service klipper stop
cd ~/klipper

make clean KCONFIG_CONFIG=octopus_v1.1_klipper.config
make menuconfig KCONFIG_CONFIG=octopus_v1.1_klipper.config
make -j4 KCONFIG_CONFIG=octopus_v1.1_klipper.config
read -p "Octopus v1.1 firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"
python3 ~/katapult/scripts/flashtool.py -f ~/klipper/out/klipper.bin -d /dev/serial/by-id/usb-Klipper_stm32f446xx_2F001C000651343437343531-if00
read -p "Octopus v1.1 firmware flashed, please check above for any errors. Press [Enter] to continue, or [Ctrl+C] to abort"

make clean KCONFIG_CONFIG=btt_ebb36_gen2_klipper.config
make menuconfig KCONFIG_CONFIG=btt_ebb36_gen2_klipper.config
make -j4 KCONFIG_CONFIG=btt_ebb36_gen2_klipper.config
read -p "BTT EBB36 Gen2 firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"
python3 ~/katapult/scripts/flashtool.py -f ~/klipper/out/klipper.bin -d /dev/serial/by-id/usb-Klipper_stm32g0b1xx_1D0005001751343532373533-if00
read -p "BTT EBB36 Gen2 firmware flashed, please check above for any errors. Press [Enter] to continue, or [Ctrl+C] to abort"

make clean KCONFIG_CONFIG=btt_eddy_duo_klipper.config
make menuconfig KCONFIG_CONFIG=btt_eddy_duo_klipper.config
make -j4 KCONFIG_CONFIG=btt_eddy_duo_klipper.config
read -p "BTT EDDY Duo firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"
python3 ~/katapult/scripts/flashtool.py -f ~/klipper/out/klipper.bin -d /dev/serial/by-id/usb-Klipper_rp2040_50443404087EC81C-if00
read -p "BTT EDDY Duo firmware flashed, please check above for any errors. Press [Enter] to continue, or [Ctrl+C] to abort"

make clean KCONFIG_CONFIG=rpi_klipper.config
make menuconfig KCONFIG_CONFIG=rpi_klipper.config
make -j4 KCONFIG_CONFIG=rpi_klipper.config
read -p "RPi firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"
make -j4 flash KCONFIG_CONFIG=rpi_klipper.config

sudo service klipper start