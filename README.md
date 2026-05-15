# Syride Software Fedora Linux
This repo can install sysride (sys-pc-tool or syride-link) in RHEL distribution (fedora, redhat ...ect)

### Required
you need libcurl
```bash
sudo dnf install libcurl
```

## Installation
run script
```bash
bash install.sh
```
or 

```bash

# change url
url="https://www.syride.com/downloads/sys-pc-tool-6.32-1_amd64.deb"

echo "install $url"
output="/tmp/syride.deb"
outputdir="/tmp/syride-extract"

echo "download $url"
wget "$url" -O "$output"

echo "extract deb..."
mkdir -p $outputdir
ar x "$output" "--output=$outputdir"

echo "extract to root directory..."
sudo tar xf "$outputdir/data.tar.xz" --directory /

echo "reload udev rules..."
sudo udevadm control --reload

echo "link libcurl-gnutls.so to libcurl.so..."
if [ ! -e "/lib64/libcurl-gnutls.so.4" ]; then
    sudo ln -s /lib64/libcurl.so.4 /lib64/libcurl-gnutls.so.4
    sudo ldconfig
fi

echo "clean..."
rm -rf output "$output" "$outputdir"

```
