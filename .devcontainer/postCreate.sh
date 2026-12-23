#!/bin/bash

set -e

echo "Starting AI Engineering Environment Setup..."

# Update Linux packages and install SL
sudo apt-get update
sudo apt-get install -y sl

# Create Python virtual environment
python -m venv .venv

# Upgrade pip
.venv/bin/python -m pip install --upgrade pip

# Install project dependencies
.venv/bin/python -m pip install -r requirements.txt

echo "Environment setup completed!"

# Display Python version
.venv/bin/python --version
