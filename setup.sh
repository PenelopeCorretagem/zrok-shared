#!/bin/bash

echo "🔧 Configurando zrok..."
echo ""

# Validação 1: Verificar se o zrok está instalado
echo "🔍 Verificando instalação do zrok..."

# Define diretório para binários
BIN_DIR="./bin"

# Verifica no PATH ou no diretório local
if which zrok > /dev/null 2>&1; then
    echo "✅ zrok encontrado no PATH"
elif [ -f "$BIN_DIR/zrok" ] || [ -f "$BIN_DIR/zrok.exe" ]; then
    echo "✅ zrok encontrado em $BIN_DIR"
    export PATH="$BIN_DIR:$PATH"
else
    echo "❌ zrok não encontrado."
    echo ""
    read -p "📦 Deseja baixar o zrok? (S/n): " resposta
    
    if [ "$resposta" != "n" ] && [ "$resposta" != "N" ]; then
        echo "⬇️  Baixando zrok v1.1.10 para Windows..."
        
        # Cria diretório bin
        mkdir -p "$BIN_DIR"
        
        ZROK_URL="https://github.com/openziti/zrok/releases/download/v1.1.10/zrok_1.1.10_windows_amd64.tar.gz"
        ZROK_TAR="$BIN_DIR/zrok_1.1.10_windows_amd64.tar.gz"
        
        if curl -L -o "$ZROK_TAR" "$ZROK_URL"; then
            echo "✅ Download concluído!"
            echo "📦 Extraindo arquivos..."
            
            if tar -xzf "$ZROK_TAR" -C "$BIN_DIR"; then
                echo "✅ Extração concluída!"
                rm -f "$ZROK_TAR"
                
                if [ -f "$BIN_DIR/zrok.exe" ]; then
                    echo "✅ zrok.exe instalado em $BIN_DIR"
                    export PATH="$BIN_DIR:$PATH"
                else
                    echo "❌ Erro: zrok.exe não foi encontrado após extração."
                    exit 1
                fi
            else
                echo "❌ Erro ao extrair o arquivo."
                exit 1
            fi
        else
            echo "❌ Erro ao baixar o zrok."
            exit 1
        fi
    else
        echo "❌ zrok é necessário para continuar."
        exit 1
    fi
fi
echo ""

# Validação 2: Verificar se o diretório config existe
echo "🔍 Verificando diretório config..."
if [ ! -d "config" ]; then
    echo "❌ Diretório 'config' não encontrado."
    echo "   Execute o script no diretório correto do projeto."
    exit 1
fi
echo "✅ Diretório config encontrado"
echo ""

# Validação 3: Verificar arquivos necessários
echo "🔍 Verificando arquivos de configuração..."
if [ ! -f "config/environment.json" ]; then
    echo "❌ Arquivo 'config/environment.json' não encontrado."
    exit 1
fi
if [ ! -f "config/identities/environment.json" ]; then
    echo "❌ Arquivo 'config/identities/environment.json' não encontrado."
    exit 1
fi
echo "✅ Arquivos necessários encontrados"
echo ""

# Validação 4: Verificar se já existe configuração
if [ -f "$HOME/.zrok/environment.json" ]; then
    echo "⚠️  Já existe uma configuração do zrok"
    read -p "   Deseja sobrescrever? (s/N): " resposta
    
    if [ "$resposta" != "s" ] && [ "$resposta" != "S" ]; then
        echo "❌ Operação cancelada."
        exit 0
    fi
    echo ""
fi

# Criar diretório e copiar arquivos
echo "📁 Configurando credenciais compartilhadas..."
mkdir -p "$HOME/.zrok"
cp -r config/* "$HOME/.zrok/"
echo "✅ Credenciais compartilhadas configuradas"
echo "💡 Todos os usuários usarão o mesmo túnel reservado"
echo ""

# Testar configuração
echo "🔍 Testando configuração..."
if zrok status > /dev/null 2>&1; then
    echo "✅ Configuração válida!"
    echo ""
    zrok status
else
    echo "⚠️  Não foi possível validar a configuração."
    echo "   Execute 'zrok status' para mais detalhes."
fi

echo ""
echo "🎉 Pronto! Agora você pode usar: ./start-tunnel.sh"