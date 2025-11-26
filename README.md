# Zrok Shared - Túnel Compartilhado para Projeto PI

Este repositório contém a configuração compartilhada do túnel zrok para o projeto Penelope API. Todos os membros da equipe utilizam as mesmas credenciais para acessar o túnel reservado.

## Pré-requisitos

- Git Bash (Windows) ou terminal Bash
- Conexão com a internet
- Acesso ao repositório

## Instalação e Configuração

### 1. Clone o Repositório

```bash
git clone https://github.com/PenelopeCorretagem/zrok-shared.git
cd zrok-shared
```

### 2. Execute o Script de Configuração

O script `setup.sh` realizará automaticamente:
- Download do executável zrok (se necessário)
- Validação dos arquivos de configuração
- Cópia das credenciais compartilhadas para o diretório local do usuário

Execute o comando:

```bash
./setup.sh
```

Durante a execução, o script irá:
1. Verificar se o zrok está instalado
2. Oferecer o download automático caso não esteja presente
3. Validar os arquivos de configuração necessários
4. Solicitar confirmação caso já exista uma configuração prévia
5. Configurar as credenciais compartilhadas

### 3. Inicie o Túnel

Após a configuração bem-sucedida, inicie o túnel com:

```bash
./start-tunnel.sh
```

O túnel será iniciado e ficará ativo até que você pressione `Ctrl+C`.

## Informações do Túnel

- **Nome da reserva**: `penelopeapi`
- **Porta local**: `8081`
- **URL pública**: `https://penelopeapi.share.zrok.io`

## Observações Importantes

### Credenciais Compartilhadas

Este projeto utiliza credenciais compartilhadas armazenadas no diretório `config/`. Todos os membros da equipe compartilham o mesmo túnel reservado, permitindo acesso consistente ao serviço.

**Não modifique os arquivos em `config/` sem autorização.**

### Arquivos Ignorados

O diretório `bin/` contém os executáveis do zrok e está configurado no `.gitignore`. Cada desenvolvedor fará o download automaticamente ao executar o script de setup.

### Porta Local

Certifique-se de que seu serviço está executando na porta `8081` antes de iniciar o túnel. O zrok irá encaminhar o tráfego da URL pública para `localhost:8081`.

## Solução de Problemas

### Erro: "zrok não está configurado"

Execute novamente o script de configuração:

```bash
./setup.sh
```

### Erro: "Porta já em uso"

Verifique se outro processo está utilizando a porta 8081 ou se o túnel já está em execução em outra janela do terminal.

### Erro de Download

Caso o download do zrok falhe, você pode baixar manualmente em:
```
https://github.com/openziti/zrok/releases/download/v1.1.10/zrok_1.1.10_windows_amd64.tar.gz
```

Extraia o arquivo na pasta `bin/` do projeto.

## Estrutura do Projeto

```
zrok-shared/
├── config/               # Credenciais compartilhadas (commitadas)
│   ├── environment.json
│   ├── metadata.json
│   └── identities/
│       └── environment.json
├── bin/                  # Executáveis do zrok (ignorados no git)
├── setup.sh              # Script de configuração inicial
├── start-tunnel.sh       # Script para iniciar o túnel
├── .gitignore
└── README.md
```