mkdir -p /sdcard/imeibackup

for part in nvcfg nvdata persist protect1 protect2 oem_misc1 opconfig opcust; do
  dd if=/dev/block/by-name/$part of=/sdcard/imeibackup/${part}.img
done

for part in seccfg nvram proinfo sec1 frp para dram_para boot_para flashinfo; do
  dd if=/dev/block/by-name/$part of=/sdcard/imeibackup/${part}.bin
done

dd if=/dev/block/sdc of=/sdcard/imeibackup/gpt.bin bs=4096 count=34

echo ""
echo "Backup successfully completed"
echo ""
echo "Backup stored in /sdcard/imeibackup"
