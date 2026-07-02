FROM ubuntu:22.04

# 1. Non-interactive setup
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Kolkata
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Optimized Build Step (Combine sections 2 & 3)
RUN apt-get update && apt-get install -y \
    build-essential cmake git python3-pip \
    tcl-dev tk-dev libreadline-dev libboost-dev \
    bison flex gawk libffi-dev libx11-dev \
    curl wget vim unzip graphviz \
    yosys iverilog verilator gtkwave klayout nano \
    && rm -rf /var/lib/apt/lists/*

# 4. Install Python-based Verification & Automation tools
RUN pip3 install --no-cache-dir \
    cocotb \
    cocotb-test \
    pandas \
    streamlit \
    click \
    numpy \
    matplotlib

# 5. Placeholder for OpenROAD/OpenLane 
# Create and set the project workspace
RUN mkdir -p /workspaces/project_workspace
WORKDIR /workspaces/project_workspace

# 6. Set up shell environment
CMD ["/bin/bash"]

COPY flow /usr/local/bin/flow

# ... (rest of your Dockerfile)
# Install Python tools for AI orchestration
RUN pip3 install --no-cache-dir \
    aider-chat \
    requests

# Copy your custom 'flow' script into the container's path
COPY flow /usr/local/bin/flow
RUN chmod +x /usr/local/bin/flow

# Copy the skills.md so the AI always knows your environment
COPY skills.md /workspaces/skills.md
# ...
