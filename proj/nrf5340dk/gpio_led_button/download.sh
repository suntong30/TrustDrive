#!/bin/bash
rm -rf zephyr.bin zephyr.elf
scp user@192.168.119.128:/home/user/zephyrproject/build/zephyr/zephyr.elf .
scp user@192.168.119.128:/home/user/zephyrproject/build/zephyr/zephyr.bin .
arm-none-eabi-objdump -d zephyr.elf -m arm > zephyr.asm
./extract.py