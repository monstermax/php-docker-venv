#!/bin/bash

cd `dirname $0`

mkdir -p dist

# Build archive
cd template
tar -czf /tmp/payload-ndv.tar.gz bin config venv_lib
cd ..

# Build installer
cat installer_lib/installer.sh /tmp/payload-ndv.tar.gz > dist/php-venv-installer.sh
chmod +x dist/php-venv-installer.sh
rm -f /tmp/payload-ndv.tar.gz


echo "Script written into $(realpath ./dist/php-venv-installer.sh)"

