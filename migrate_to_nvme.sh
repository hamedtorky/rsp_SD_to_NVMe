echo -e "${GREEN}Updated fstab:${NC}"
cat /mnt/nvme_root/etc/fstab

echo ""
echo -e "${GREEN}Step 6: Updating boot configuration...${NC}"

# Check if cmdline.txt exists (Raspberry Pi)
if [ -f /mnt/nvme_root/boot/firmware/cmdline.txt ]; then
    cp /mnt/nvme_root/boot/firmware/cmdline.txt /mnt/nvme_root/boot/firmware/cmdline.txt.backup

    # Get PARTUUID of root partition
    ROOT_PARTUUID=$(blkid -s PARTUUID -o value /dev/nvme0n1p2)

    # Update cmdline.txt to boot from NVMe
    sed -i "s|root=[^ ]*|root=PARTUUID=$ROOT_PARTUUID|g" /mnt/nvme_root/boot/firmware/cmdline.txt

    echo -e "${GREEN}Updated cmdline.txt:${NC}"
    cat /mnt/nvme_root/boot/firmware/cmdline.txt
else
    echo -e "${YELLOW}No cmdline.txt found. You may need to update boot configuration manually.${NC}"
fi

# Check for config.txt (Raspberry Pi)
if [ -f /mnt/nvme_root/boot/firmware/config.txt ]; then
    echo -e "${GREEN}Checking config.txt for NVMe boot support...${NC}"
    if ! grep -q "BOOT_ORDER=0xf416" /mnt/nvme_root/boot/firmware/config.txt; then
        echo -e "${YELLOW}Note: You may need to enable NVMe boot in config.txt${NC}"
    fi
fi

echo ""
echo -e "${GREEN}Step 7: Unmounting NVMe partitions...${NC}"
sync
umount /mnt/nvme_root/boot/firmware
umount /mnt/nvme_root
rmdir /mnt/nvme_boot /mnt/nvme_root

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Migration completed successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Review the changes above"
echo "2. Reboot your system: sudo reboot"
echo "3. After reboot, verify you're running from NVMe: df -h"
echo "4. If boot is successful, you can safely remove or repurpose the SD card"
echo ""
echo -e "${YELLOW}Backup files created:${NC}"
echo "- /boot/firmware/cmdline.txt.backup (on NVMe)"
echo "- /etc/fstab.backup (on NVMe)"
echo ""
EOF
chmod +x /home/hamed/migrate_to_nvme.sh