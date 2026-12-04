#=================================================================================================================
#==== 9246»Ö¸´local.tar
#=================================================================================================================
updatefile="/usr/local/update/local.tar"      
backupfile="/usr/local/local.tar"
dst="/usr/local/"
exclude="/usr/local/bkfile/exclude.sys"
cd /usr/local


rm -rf local.tar
if [ -f "${exclude}" ]; then 
	tar -cf local.tar -X "${exclude}" *
else
	tar -cvf local.tar *
fi 
