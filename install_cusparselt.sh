#!/bin/bash

# Setting script behaviour
set -ex

# cuSPARSELt license: https://docs.nvidia.com/cuda/cusparselt/license.html
CUDA_VERSION="12"
CUSPARSELT_URL="https://developer.download.nvidia.com/compute/cusparselt/redist/libcusparse_lt/linux-aarch64"
CUSPARSELT_VERSION="0.8.1.1"
CUSPARSELT_NAME="libcusparse_lt-linux-aarch64-${CUSPARSELT_VERSION}_cuda${CUDA_VERSION}-archive"

# Create and enter temp working directory
mkdir -p tmp_cusparselt && cd tmp_cusparselt

# Download the archive
wget "${CUSPARSELT_URL}/${CUSPARSELT_NAME}.tar.xz"

# Extract the archive
tar xf "${CUSPARSELT_NAME}.tar.xz"

# Install headers and libraries (Needs root access to copy to the destination)
sudo cp -a "${CUSPARSELT_NAME}/include/"* /usr/local/cuda/include/
sudo cp -a "${CUSPARSELT_NAME}/lib/"* /usr/local/cuda/lib64/

# Clean up
cd ..
rm -rf tmp_cusparselt

# Update linker cache
sudo ldconfig