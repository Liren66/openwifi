echo "OmniCore SDR OpenWiFi: loading bitstream"
if load ${devtype} ${devnum}:${distro_bootpart} 0x10000000 system_top.bit; then
	fpga loadb 0 0x10000000 ${filesize}
else
	echo "ERROR: system_top.bit not found"
fi
load ${devtype} ${devnum}:${distro_bootpart} 0x02080000 uImage
load ${devtype} ${devnum}:${distro_bootpart} 0x02000000 devicetree.dtb
setenv bootargs "console=ttyPS0,115200n8 earlycon root=/dev/mmcblk0p2 rw rootfstype=ext4 rootwait clk_ignore_unused cpuidle.off=1 net.ifnames=0"
bootm 0x02080000 - 0x02000000
