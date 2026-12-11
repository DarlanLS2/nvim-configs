# Executar o container
   Este é um guia para executar o container que contem o meu ambiente de
   desenvolvimento.

## 1. Requisitos
  Para rodar é necessario ter instalado:

  1. Docker

## 2. Executar o container
  Para executar o container, siga o passo a passo:

  1. Abra o terminal no diretorio do repositorio clonado

  2. Execute: 

    docker buildx build -t nvim:latest --load .

  3. Execute o comando trocando o path da pasta do projeto:

    docker run -it --name nvim -v "<pasta_projeto>:/root/Desktop" nvim:latest

## 3. Comandos uteis
  Lista de comandos que podem ser uteis

  1. Execute para parar um container:

    docker stop nvim

  2. Execute para excluir um container: 
   
    docker rm nvim
 
  3. Execute para listar os containers:

    docker ps -a

  4. Execute para acessar novamente o container:

    docker start -ai nvim
