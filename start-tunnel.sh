#!/bin/bash

# Configurações
RESERVE_NAME="penelopeapi"
LOCAL_PORT=8081

# Define diretório de binários
BIN_DIR="./bin"

# Adicionar diretório bin ao PATH se zrok estiver presente
if [ -f "$BIN_DIR/zrok" ] || [ -f "$BIN_DIR/zrok.exe" ]; then
    export PATH="$BIN_DIR:$PATH"
fi

echo "🚀 Iniciando túnel zrok..."
echo ""
echo "📍 Nome da reserva: $RESERVE_NAME"
echo "🔌 Porta local: $LOCAL_PORT"
echo "🌐 URL pública: https://$RESERVE_NAME.share.zrok.io"
echo ""
echo "⚠️  Certifique-se de que seu serviço está rodando em localhost:$LOCAL_PORT"
echo ""
echo "👉 Pressione Ctrl+C para parar o túnel"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Verificar se zrok está disponível
if ! which zrok > /dev/null 2>&1; then
    echo "❌ Erro: zrok não encontrado!"
    echo "Execute primeiro: ./setup.sh"
    exit 1
fi

# Verificar se zrok está configurado
if ! zrok status > /dev/null 2>&1; then
    echo "❌ Erro: zrok não está configurado!"
    echo "Execute primeiro: ./setup.sh"
    exit 1
fi

# Iniciar o túnel
zrok share reserved $RESERVE_NAME