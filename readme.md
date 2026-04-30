**1. Clonagem dos Repositórios**
Primeiro, faça o clone dos códigos fontes da API e do Banco de Dados nas pastas desejadas:
`git clone https://github.com/profjoaomenk/mysql-dimdim.git`
`git clone https://github.com/profjoaomenk/transacoes-api.git`

**2. Preparação da Infraestrutura**
No terminal, crie a rede para comunicação e o volume para persistência de dados executando:
`docker network create dimdim-network`
`docker volume create mysql-dimdim-data`

**3. Subindo o Banco de Dados**
Navegue até a pasta do banco (`cd mysql-dimdim`) e execute o comando de criação do container do MySQL presente no script `setup-ambiente.sh`. Ele irá subir na porta 3306.

**4. Subindo a API**
Navegue até a pasta da API (`cd ../transacoes-api`) e execute o comando de criação do container da aplicação presente no script `setup-ambiente.sh`. Ele irá subir na porta 8080, realizar o build com Maven e conectar automaticamente ao banco de dados através da rede Docker criada.

**5. Validação**
Verifique se os containers estão rodando com o comando `docker ps`.