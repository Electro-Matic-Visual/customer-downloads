mkdir /tmp/bootfs
mount /dev/mmcblk0p1 /tmp/bootfs
mv /usr/local/update/am335x-boneblack.dtb /tmp/bootfs/dtbs/am335x-boneblack.dtb
sync
umount /tmp/bootfs
