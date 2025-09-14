#!/bin/bash

# IsaacLab wrapper script to fix URDF library path issues
# Usage: ./isaaclab_fixed.sh [script] [args...]

# Activate the conda environment
conda activate bot

# Set the correct library path for Lula URDF libraries
export LD_LIBRARY_PATH="/home/paperspace/miniconda3/envs/bot/lib/python3.10/site-packages/isaacsim/exts/isaacsim.robot_motion.lula/pip_prebundle/_lula_libs:$LD_LIBRARY_PATH"

# Run the provided command with all arguments
exec "$@"
