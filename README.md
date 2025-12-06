# rsp_SD_to_NVMe

A script to migrate a Raspberry Pi operating system from an SD card to an NVMe drive, enabling faster boot times and improved performance.

## Overview

This project provides a bash script that automates the process of migrating a Raspberry Pi's root filesystem from an SD card to an NVMe SSD. The script handles:

- Copying the entire filesystem from SD card to NVMe
- Updating the partition table and filesystem UUID
- Configuring boot parameters (`cmdline.txt`)
- Updating filesystem mount points (`fstab`)
- Creating backups of modified configuration files

## Requirements

- Raspberry Pi with NVMe boot support (Pi 5 or Pi 4 with appropriate firmware)
- NVMe SSD connected to the Raspberry Pi
- SD card with existing Raspberry Pi OS installation
- Root/sudo access
- Basic knowledge of Linux filesystem operations

## Installation

1. Clone this repository:
```bash
git clone https://github.com/hamedtorky/rsp_SD_to_NVMe.git
cd rsp_SD_to_NVMe
```

2. Make the script executable:
```bash
chmod +x migrate_to_nvme.sh
```

## Usage

Run the migration script with sudo:

```bash
sudo ./migrate_to_nvme.sh
```

The script will:
1. Mount the SD card partitions
2. Mount the NVMe partitions
3. Copy the entire filesystem
4. Update the root partition UUID
5. Configure boot settings
6. Unmount all partitions

## Post-Migration

After the script completes successfully:

1. **Review Changes**: Check the output to ensure all steps completed without errors
2. **Reboot**: Run `sudo reboot` to restart your system from NVMe
3. **Verify**: After reboot, verify you're running from NVMe with `df -h`
4. **Cleanup**: If boot is successful, you can safely remove or repurpose the SD card

## Backup Files

The script creates backup copies of modified files on the NVMe drive:

- `/boot/firmware/cmdline.txt.backup` - Original boot command line
- `/etc/fstab.backup` - Original filesystem mount table

## Troubleshooting

### Boot Issues
- Ensure your Raspberry Pi firmware supports NVMe boot (check Pi 5 or updated Pi 4 firmware)
- Verify the NVMe drive is properly connected
- Check that `BOOT_ORDER=0xf416` is set in `/boot/firmware/config.txt` if needed

### Device Detection
- Confirm NVMe drive is detected: `lsblk` or `nvme list`
- Check SD card device: `lsblk` to identify `/dev/sdX` or `/dev/mmcblk0`

## License

This project is provided as-is for educational and personal use.

## Support

For issues or questions, please open an issue on the GitHub repository.