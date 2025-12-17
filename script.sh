systemctl stop docker
rm -rf /var/lib/docker
mkdir -p /rom/overlay/mnt/lower /rom/overlay/mnt/work /rom/overlay/mnt/upper /rom/overlay/mnt/merged /rom/overlay/var/lib/docker/overlay2
umount -l /rom/overlay/mnt/merged > /dev/null 2>&1
umount -f /rom/overlay/mnt/merged > /dev/null 2>&1
umount -l /rom/overlay/mnt/lower > /dev/null 2>&1
umount -f /rom/overlay/mnt/lower > /dev/null 2>&1
mount -o ro,norecovery /dockerimages/ignite_vfs.ext4 /rom/overlay/mnt/lower
mount -t overlay "overlay:ignite_vfs" -o lowerdir=/rom/overlay/mnt/lower,upperdir=/rom/overlay/mnt/upper,workdir=/rom/overlay/mnt/work /rom/overlay/mnt/merged
cp -rf /rom/overlay/mnt/merged/image /rom/overlay/var/lib/docker/
rm -rf /rom/overlay/var/lib/docker/overlay2/l
ln -sf /rom/overlay/mnt/merged/overlay2/* /rom/overlay/var/lib/docker/overlay2/
rm -rf /rom/overlay/var/lib/docker/overlay2/l
cp -rf /rom/overlay/mnt/merged/overlay2/l /rom/overlay/var/lib/docker/overlay2
ln -s /rom/overlay/var/lib/docker /var/lib/docker
systemctl start docker