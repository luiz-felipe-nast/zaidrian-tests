from alpine:3.22
workdir /app
run apk update && apk add xorriso
run wget https://dl-cdn.alpinelinux.org/alpine/v3.22/releases/x86_64/alpine-virt-3.22.1-x86_64.iso -O alpine.iso
cmd ["/app/run.sh"]

