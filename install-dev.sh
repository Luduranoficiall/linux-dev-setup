#!/bin/bash

echo "🔥 Iniciando instalação completa do ambiente de desenvolvimento PROFISSIONAL..."

# Atualizar sistema
sudo apt update -y && sudo apt upgrade -y

# Dependências essenciais
sudo apt install -y \
python3 python3-pip python3-venv \
git curl wget \
build-essential gcc g++ make \
docker.io docker-compose-plugin \
nodejs npm \
minicom \
avrdude \
libusb-1.0-0-dev

# Node LTS
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt install -y nodejs

# Docker sem sudo
sudo usermod -aG docker $USER

# Pastas padrão
mkdir -p ~/Dev && mkdir -p ~/Dev/Projetos

# Git
git config --global init.defaultBranch main

# Libs Python
pip install --upgrade pip
pip install fastapi uvicorn[standard] \
pydantic requests pandas numpy matplotlib \
scikit-learn python-dotenv pyserial jinja2 rich

# Extensões VS Code
EXTENSIONS=(
ms-python.python
ms-python.pylance
ms-python.debugpy
ms-python.black-formatter
charliermarsh.ruff
ms-python.isort
eamodio.gitlens
github.vscode-pull-request-github
ms-azuretools.vscode-docker
ms-vscode-remote.remote-containers
ms-vscode-remote.vscode-remote-extensionpack
bradlc.vscode-tailwindcss
ecmel.vscode-html-css
pranaygp.vscode-css-peek
dsznajder.es7-react-js-snippets
esbenp.prettier-vscode
rangav.vscode-thunder-client
humao.rest-client
mtxr.sqltools
mtxr.sqltools-driver-postgresql
mtxr.sqltools-driver-mysql
mongodb.mongodb-vscode
platformio.platformio-ide
espressif.esp-idf-extension
microsoft.vscode-remote-ssh
ms-vscode.cpptools
usernamehw.errorlens
yzhang.markdown-all-in-one
pkief.material-icon-theme
dracula-theme.theme-dracula
)

for ext in "${EXTENSIONS[@]}"; do
    code --install-extension "$ext"
done

echo ""
echo "🎉🔥 AMBIENTE COMPLETO INSTALADO! Reinicie o terminal para ativar Docker sem sudo."
echo "ARRASA! 🚀"
