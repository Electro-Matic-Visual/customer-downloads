cd /usr/local/playdata/d/
cp PXL.CSV tPXL.CSV
cp SIGNAL.CSV tSIGNAL.CSV
sed -i '1d' tPXL.CSV
sed -i '1d' tSIGNAL.CSV
sqlite3 /usr/local/db/tileinfolog.db  <<EOF
.separator ,
.import tPXL.CSV PixelStatus
.import tSIGNAL.CSV PixelSignalErr
.quit
sync
EOF
