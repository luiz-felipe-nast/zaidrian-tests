#!/bin/bash

touch run.sh && chmod a+x "$_"
rm -rf apkovl && mkdir apkovl && cd "$_"
mkdir -p etc/runlevels/sysinit etc/runlevels/boot etc/runlevels/default etc/local.d
ln -sf /etc/init.d/hwdrivers etc/runlevels/sysinit/hwdrivers
ln -sf /etc/init.d/modloop etc/runlevels/sysinit/modloop  
ln -sf /etc/init.d/modules etc/runlevels/boot/modules
ln -sf /etc/init.d/local etc/runlevels/default/local
cat <<'eof' > etc/local.d/custom.start
#!/bin/sh
exec >> /dev/console
echo first test
eof
chmod a+x etc/local.d/custom.start


