import tensorrt
import torch
import torchvision
import torch_tensorrt

print("Torch Version: ", torch.__version__)
print("Torchvision Version: ", torchvision.__version__)
print("Cuda Device Available: ", torch.cuda.is_available())
print("TensorRT Version:", tensorrt.__version__)
print("Torch-TensorRT Version:", torch_tensorrt.__version__)