#!/bin/bash

nvcc --version
nvidia-ctk --version
nvidia-smi
python --version
uv --version

apt-get update && apt-get install -y --no-install-recommends ca-certificates curl gnupg2

curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg && curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | tee /etc/apt/sources.list.d/nvidia-container-toolkit.list

apt-get update

apt-get install -y nvidia-container-toolkit=1.19.1-1 nvidia-container-toolkit-base=1.19.1-1 libnvidia-container-tools=1.19.1-1 libnvidia-container1=1.19.1-1

git clone https://github.com/immich-app/immich.git
cd immich/machine-learning
uv venv .venv --python 3.12
source .venv/bin/activate
uv sync --extra cuda --no-dev
python -m immich_ml  > ./immich-ml.log 2>&1
