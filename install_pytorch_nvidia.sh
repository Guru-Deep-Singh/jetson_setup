#!/bin/bash

# Setting script behaviour
set -ex

# Setting up venv and activating it
MY_ENV="test_env_jetson"
python -m venv ${MY_ENV}
source ${MY_ENV}/bin/activate

mkdir tmp_pytorch && cd tmp_pytorch

# Get the pytorch wheel
wget https://developer.download.nvidia.com/compute/redist/jp/v61/pytorch/torch-2.5.0a0+872d972e41.nv24.08.17622132-cp310-cp310-linux_aarch64.whl

# Install the wheel
pip install torch-2.5.0a0+872d972e41.nv24.08.17622132-cp310-cp310-linux_aarch64.whl

# Install numpy in env to avoid warnings
pip install numpy==1.26.4

# Clean up
cd .. && rm -rf tmp_pytorch