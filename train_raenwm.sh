#!/bin/bash

# Training script for RAE-NWM

# Initialize conda and activate the environment
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate raenwm

# Set the config file (change this to your nomad/huron config if you created one)
CONFIG_FILE="config/recon.yaml"

# Basic training command (Single GPU)
echo "Starting training using config: $CONFIG_FILE"
python train.py \
    --config "$CONFIG_FILE" \
    --epochs 50 \
    --global-seed 42 \
    --log-every 100 \
    --ckpt-every 5000 \
    --eval-every 1000 \
    --torch-compile 1 \
    --is-quadro

# ---------------------------------------------------------
# MULTI-GPU TRAINING (Uncomment below if using multiple GPUs)
# ---------------------------------------------------------
# NUM_GPUS=2
# echo "Starting multi-GPU training on $NUM_GPUS GPUs..."
# torchrun --nproc_per_node=$NUM_GPUS train.py \
#     --config "$CONFIG_FILE" \
#     --epochs 50 \
#     --global-seed 42 \
#     --log-every 100 \
#     --ckpt-every 5000 \
#     --eval-every 1000 \
#     --torch-compile 1 \
#     --is-quadro
