FROM debian:12

# Instala ferramentas essenciais
RUN apt-get update && apt-get install -y --no-install-recommends \
  git \
  build-essential \
  python3 \
  python3-pip \
  nodejs \
  npm \
  unzip \
  wget \
  ca-certificates \
  ripgrep \
  fd-find \
  bat \
  zoxide \
  xclip \
  curl \
  fzf

# Instala o tldr
RUN pip install --break-system-packages tldr  

# Instala o tree-sitter
RUN npm install -g tree-sitter-cli 

# Insatala o zellij
RUN curl -LO https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-musl.tar.gz \
  && tar -xvzf zellij-x86_64-unknown-linux-musl.tar.gz \
  && chmod +x zellij \
  && mv zellij /usr/local/bin/

# Clone o repositorio do nvim
RUN git clone --depth 1 https://github.com/DarlanLS2/nvim-configs.git /root/.config/nvim

# Copia o .bashrc padrão do repositorio
RUN cat /root/.config/nvim/.bashrc > /root/.bashrc

# Instala o Neovim
RUN curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz \
  && rm -rf /opt/nvim-linux-x86_64 \
  && tar -C /opt -xzf nvim-linux-x86_64.tar.gz \
  && echo 'PATH="$PATH:/opt/nvim-linux-x86_64/bin"' >> ~/.bashrc 

# Cria a pasta Desktop
RUN mkdir -p /root/Desktop

WORKDIR /root/Desktop
