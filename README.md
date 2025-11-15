# For Jetson Nano Super
* Jetpack: 6.2 (Confirm: *apt show nvidia-jetpack*)
* CUDA: 12.6 (Confirm: *nvcc --version*)
* Python 3.10 (Confirm: *python --version*)

## Intsalling cusparselt
* Version: 0.8.1.1
run the script install_cusparselt.sh (If version needs to be changed change in script)

## Installing pyTorch and Torch TensorRT (from pyTorch)
* PyTorch Version: 2.8.0
* Torchvision Version:  0.23.0
* Torch TensorRRT Version: 2.8.0+cu126

** Note: The TensorRT 10.3.0 comes with Jetpack 6.2

Run: *./setup_venv.sh*