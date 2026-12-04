#=================================================================================================================
#==== 9246恢复local.tar
#=================================================================================================================
updatefile="/usr/local/update/local.tar"      
backupfile="/usr/local/local.tar"
dst="/usr/local/"
exclude="/usr/local/bkfile/exclude.sys"
cd /usr/local

if [ -f "${updatefile}" ]; then   
	echo "Updating ${updatefile}"
	cd /usr/local/playdata/d/
	echo "rm..."
	rm -rf `ls | grep -v "usb"`
	tar -xvf "${updatefile}" -C "${dst}"
fi

#=================================================================================================================
#==== 删除系统中/usr/local/update目录下的所有文件
#=================================================================================================================  
for file_or_dir in `ls /usr/local/update/ -a | grep -v "\.$"`
do
	echo "Remove /usr/local/update/${file_or_dir}"
	rm -rf "/usr/local/update/${file_or_dir}"
done
sync