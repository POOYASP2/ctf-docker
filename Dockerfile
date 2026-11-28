FROM --platform=linux/amd64 ghcr.io/pwndbg/pwndbg:debian12

# Install system, debugging, and inspection tools
RUN apt-get update && apt-get install -y \
    zsh \
    git \
    tmux \
    cgdb \
    file \
    strace \
    ltrace \
    patchelf \
    gcc \
    make \
    netcat-openbsd \
    curl \
    nano \
    vim \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Install Oh My Zsh and set the agnoster theme
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended \
    && sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="agnoster"/' /root/.zshrc

# Install Python CTF tools
RUN pip3 install --break-system-packages \
    pwntools \
    ROPgadget \
    z3-solver

WORKDIR /work
CMD ["zsh"]