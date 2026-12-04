IPADDR=$(ifconfig|grep "inet addr:"|grep -v "127.0.0.1"|cut -d: -f2|awk '{print $1}')
ENTER=$"/n"
serverkey="server.crt";
cakey="ca.key";
PW="123456"

cd /usr/local/openssl/

if ! test -s $cakey ; then
exit 0
fi

rm index.txt
touch index.txt
echo 00 > serial

if ! test -s $serverkey ; then
mkdir certs newcerts private
./openssl genrsa -des3  -passout pass:123456 -out server.key 1024  #create server.key
./openssl rsa -passin pass:123456 -in server.key -out server.key  #server.key no pw
fi
cp openssl.cnf openssl1.cnf
printf "\n[SAN]\nIP.1 = $IPADDR" >> openssl1.cnf

./openssl req -new -sha256 -key server.key -out server.csr -config openssl1.cnf -subj "/C=cn/ST=gd/L=fs/O=qs/OU=qs/CN=$IPADDR"
./openssl ca -in server.csr -md sha256  -out server.crt -cert ca.crt -keyfile ca.key -batch -extensions v3_req -config openssl1.cnf

if test -s $serverkey ; then
cp -f server.crt /usr/local/boa-0.94.13/server.crt
cp -f server.key /usr/local/boa-0.94.13/server.key
fi

