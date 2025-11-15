#!/bin/bash

# Setting script behaviour
set -ex

# Setting up venv and activating it
MY_ENV="myenv_jetson"
python -m venv ${MY_ENV} --system-site-packages # Let tge venv see the site packages Used for TensorRT from Jetpack
source ${MY_ENV}/bin/activate

# Installing pytorch and torchvision
pip install torch==2.8.0 torchvision==0.23.0 --index-url https://pypi.jetson-ai-lab.io/jp6/cu126
# Intalling torch_tensorrt
pip install torch_tensorrt==2.8.0 --index-url https://pypi.jetson-ai-lab.io/jp6/cu126 --no-deps

# Installing dllist
pip install dllist



