\# STILL WIP\*  

!\[Samsung Galaxy Tab A7 Lite\](./refs//MAIN.png)  
   
   
\## Device Specifications  
   
\### Samsung Galaxy Tab A7 Lite (gta7lite)  
   
| Component | Specification |  
|-----------|--------------|  
| \*\*Chipset\*\* | Mediatek MT6765/MT8768 Helio P22T |  
| \*\*GPU\*\* | PowerVR GE8320 |  
| \*\*RAM\*\* | 2/3/4 GB |  
| \*\*Storage\*\* | 32/64 GB |  
| \*\*Card Slot\*\* | microSD |  
| \*\*SIM\*\* | Nano-SIM (GSM / HSPA / LTE) |  
| \*\*Battery\*\* | Li-Po 5100 mAh (non-removable) |  
| \*\*Display\*\* | 8.7" TFT LCD, 800x1340 pixels |  
| \*\*Rear Camera\*\* | 2 MP |  
| \*\*Front Camera\*\* | 0.8 MP |  
| \*\*OS (Shipped)\*\* | Android 11 (Latest: Android 14) |  
| \*\*Kernel\*\* | 4.19.191 |  
   
\---  
   
\## Current Status  
   
\*\*Current Stage:\*\* only fix start to lomiri desktop failed , all correct  
   
!\[UBports on Samsung Galaxy Tab A7 Lite\](./refs//LOGO.png)  
   
   
   
\## 🔓 Unlock Bootloader  
   
   
\> \*\*Note:\*\* find video tutorials on YouTube by searching "unlock bootloader Samsung"  
   
✅ \*\*Your device bootloader is now unlocked!\*\*  
   
\---  
   
\## 📥 Build Guide  
   
\### !!!install Custom recovery before it!!!  
\### Step 1: Build Ubuntu Touch  
   
\`\`\`bash  
./build.sh  
\`\`\`  
   
\`\`\`bash  
   
./build/prepare-fake-ota.sh out/device_gta7litewifi_usrmerge.tar.xz ota    
\`\`\`  
   
\`\`\`bash  
./build/system-image-from-ota.sh ota/ubuntu_command images  
\`\`\`  
   
\## 📥 Flash guide  
\### Step 1: Flash Boot Image  
   
\`\`\`bash  
fastboot flash boot images/boot.img  
\`\`\`  
   
\### Step 2: Flash Recovery  
   
\`\`\`bash  
fastboot flash revovery recovery.img  
\`\`\`  
   
\### Step 4: Enter Fastboot Mode  
   
Hold \*\*VOLUME UP + POWER BUTTON\*\* simultaneously until you enter RECOVERY mode.  
   
go Advanded > Enter fastboot  
   
!\[UBports recovery on Samsung Galaxy Tab A7 Lite\](./refs//RECOVERY.png)  
\*\*UBports recovery on Samsung Galaxy Tab A7 Lite (gta7lite/gta7litewifi)\*\*  
   
\### Step 5: Format Userdata  
   
   
\`\`\`bash  
fastboot format:ext4 userdata  
\`\`\`  
   
\### Step 6: install System  
   
\`\`\`bash  
fastboot flash system images/rootfs.img  
\`\`\`  
   
\### Step 11: Reboot  
   
\`\`\`bash  
fastboot reboot  
\`\`\`  
   
reboot and try debug it  
   
