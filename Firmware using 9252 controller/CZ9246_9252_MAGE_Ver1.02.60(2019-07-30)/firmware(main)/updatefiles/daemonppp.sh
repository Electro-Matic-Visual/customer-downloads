
while true
do
D1_Count1=`ps aux | grep "pppd" | grep -v grep | wc -l`
if [ $D1_Count1 -lt 1 ]; then
    sh /usr/local/drivers/pppcall.sh
fi

sleep 10
done

