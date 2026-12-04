cd /usr/local/drivers
export LD_LIBRARY_PATH=/usr/local/drivers:$LD_LIBRARY_PATH
echo 1 > /proc/kc_fiber_enable
if [ -h /usr/local/bin/www/www/images/screenshot.jpeg ]; then 
    echo 
else
    echo "create screenshot link..."
    ln -s /tmp/screenshot.jpeg /usr/local/bin/www/www/images/screenshot.jpeg
fi
./ethtool -s eth0 speed 100 duplex full
insmod fpgaload_drv.ko
mknod /dev/fpgainit c 231 0
insmod edma.ko
mknod /dev/edma c 222 0
mknod /dev/fpga c 222 1
insmod miscio.ko
mknod /dev/miscio c 235 0
amixer cset numid=3,iface=MIXER,name='PCM Playback Volume' 110
sh daemonppp.sh &
./fpgaloader &
