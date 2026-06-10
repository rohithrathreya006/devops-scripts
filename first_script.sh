#!/bin/bash

echo "Disk warning check :"
df -h |grep -v "filesystem" | awk '{print $5 , $9}' | while read usage mount; do
usage_num=${usage%\%}
if [ "$usage_num" -gt 80 ]; then 
echo  "warning: $mount is at $usage usage"
fi
done

