# STILL WIP*
![Samsung Galaxy Tab A7 Lite](./refs//MAIN.png)


## Device Specifications

### Samsung Galaxy Tab A7 Lite (gta7lite)

| Component | Specification |
|-----------|--------------|
| **Chipset** | Mediatek MT8768 (Helio P22T) |
| **GPU** | PowerVR GE8320 |
| **RAM** | 2/3/4 GB |
| **Storage** | 32/64 GB |
| **Card Slot** | microSD |
| **SIM** | Nano-SIM (GSM / HSPA / LTE) |
| **Battery** | Li-Po 5100 mAh (non-removable) |
| **Display** | 8.7" TFT LCD, 800x1340 pixels |
| **Rear Camera** | 2 MP |
| **Front Camera** | 0.8 MP |
| **OS (Shipped)** | Android 11 (Latest: Android 14) |
| **Kernel** | 4.19.191 |

---

## Current Status

**Current Stage:** fix lomiri to starting desktop


![UBports on Samsung Galaxy Tab A7 Lite](./refs//LOGO.png)

> **** maybe this port can get ubuntu touch bootable on this tablet,because Lenovo m10 gen 2 HD use same Helio P22T,PowerVR GE8320 but everthing almost work"




 ## Unlock Bootloader first


> **Note:** find video tutorials on YouTube by searching "unlock bootloader Samsung"


---

## Build Guide 

### you must have a custom recovery or heimdall (you will need it later)
### Step 1: Build Ubuntu Touch 

```bash
./build.sh
```
configure & build boot.img


```bash

 ./build/prepare-fake-ota.sh out/device_gta7litewifi_usrmerge.tar.xz ota   
```

download rootfs and merge overlay folder to tarball

```bash
./build/system-image-from-ota.sh ota/ubuntu_command images
```

convert tarball into flashable file

if you done, let do next step
## Flash guide
reboot to fastbootd or donwload mode (if use heimdall) then flash boot.img


```bash (for fastboot)
fastboot flash boot images/boot.img
```

(this must need to load halium ramdisk and kernel)


```bash
fastboot format:ext4 userdata
```
this partion must format to ext4 for ubuntu touch can use storage

```bash
fastboot flash system images/system.img
```
flash system image


```bash
fastboot reboot
```
done! you install it!
reboot next
