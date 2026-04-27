#!/bin/bash
rm -rf zephyr.bin zephyr.elf
scp user@192.168.235.134:/home/user/zephyrproject/zephyr/build/zephyr/zephyr.elf .
scp user@192.168.235.134:/home/user/zephyrproject/zephyr/build/zephyr/zephyr.bin .
arm-none-eabi-objdump -d zephyr.elf -m arm > zephyr.asm
./extract.py
