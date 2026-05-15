#!/usr/bin/env bash

cd "$(realpath "$(dirname "${BASH_SOURCE:-$0}")")"

SYRIDE_URL="https://www.syride.com"
SOFTWARE_URL="$SYRIDE_URL/fr/logiciel"

install_syride() {
    url=$1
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
}

# fetch page html
urls=$(curl "$SOFTWARE_URL" 2>/dev/null)

# grep only url sofware in 64bits
urls=$(echo "$urls" | grep -oP 'window\.location\.href="\K[^"]*amd64\.deb')

for url in $(echo "$urls" | xargs); do
    read -p "do you want to install $url ? (y/n):" -n 1 yn
    echo ""
    case $yn in
        "Y" | "y" | "yes")
            # append syride url to package url
            install_syride "$SYRIDE_URL""$url"
        ;;
        *)
    ;;
    esac
done

exit
