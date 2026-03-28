@echo off
cargo build
cargo objcopy --bin pi-blinky -- -O binary target/thumbv6m-none-eabi/debug/pi-blinky.bin
rs-dfu write --start-address 0x08000000 target/thumbv6m-none-eabi/debug/pi-blinky.bin