export LANG=C

USBPATH="/sys/devices/platform/ocp/47400000.usb/47401c00.usb/musb-hdrc.1.auto/usb2/2-1/2-1:1.2" 
INIFILE=/usr/local/drivers/pppinfo.cfg

USRNAME=`awk -F '=' '/\['USER'\]/{a=1}a==1&&$1~/'user'/{print $2;exit}' $INIFILE`
PASSWD=`awk -F '=' '/\['PASSWD'\]/{a=1}a==1&&$1~/'password'/{print $2;exit}' $INIFILE`
APN=`awk -F '=' '/\['APN'\]/{a=1}a==1&&$1~/'apn'/{print $2;exit}' $INIFILE`
PHONENUM=`awk -F '=' '/\['PHONENUM'\]/{a=1}a==1&&$1~/'phonenum'/{print $2;exit}' $INIFILE`

USRNAME=$(echo $USRNAME)
PASSWD=$(echo $PASSWD)
APN=$(echo $APN)
PHONENUM=$(echo $PHONENUM)

cat > /tmp/czppp <<EOF
115200
crtscts
modem
lock
#debug
nodetach
usepeerdns
noipdefault
defaultroute
user $USRNAME
password $PASSWD
0.0.0.0:0.0.0.0
ipcp-accept-local
ipcp-accept-remote
noccp
#persist
connect '/usr/sbin/chat -s -v -f /tmp/czppp-connect'
disconnect '/usr/sbin/chat -s -v -f /tmp/czppp-disconnet'
EOF

cat > /tmp/czppp-connect <<EOF
TIMEOUT 25
ABORT 'NO CARRIER'
ABORT 'ERROR'
ABORT 'NO DIALTONE'
ABORT 'BUSY'
ABORT 'NO ANSWER'
'' /rATZ
OK AT+CGDCONT=1,"IP","$APN"
OK-AT-OK ATDT$PHONENUM
CONNECT ''
EOF

cat > /tmp/czppp-disconnet <<EOF
ABORT "ERROR"
ABORT "NO DIALTONE"
SAY "\nSending break to the modem\n"
'' "\K"
'' "+++ATH"
SAY "\nGoodbay\n"
EOF

USBPATH="/sys/devices/platform/ocp/47400000.usb/47401c00.usb/musb-hdrc.1.auto/usb2/2-1/2-1:1.2" 

if [ -d "$USBPATH" ]; then 
    cd $USBPATH
    TTYUSBDRV=`ls | grep ttyUSB`
    echo /dev/$TTYUSBDRV
    pppd /dev/$TTYUSBDRV file  /tmp/czppp
else
    echo pppcall.sh : no 3g modem!!
fi
