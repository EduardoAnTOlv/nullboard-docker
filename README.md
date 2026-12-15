# Nullboard — Projeto Final de Docker

Projeto acadêmico desenvolvido no Instituto Federal de Educação, Ciência e Tecnologia do Ceará (IFCE) — Campus Aracati.

## Integrantes

- Eduardo Antunes Oliveira Bezerra
- Pedro Henrique

## Objetivo

Containerizar a aplicação Nullboard utilizando um Dockerfile desenvolvido pela equipe, permitindo sua execução em diferentes ambientes sem a instalação manual de dependências.

## Aplicação original

O Nullboard é uma aplicação web minimalista para gerenciamento de tarefas utilizando quadros Kanban. A aplicação utiliza HTML, CSS e JavaScript, armazenando os dados localmente no navegador.

Repositório original: https://github.com/apankrat/nullboard

## Tecnologias utilizadas

- Docker
- Nginx
- Alpine Linux
- HTML
- CSS
- JavaScript
- jQuery

## Construção da imagem

Execute o seguinte comando na raiz do projeto:

```bash
docker build -t nullboard-app .
```

## Execução do container

```bash
docker run -d --name nullboard -p 8080:80 nullboard-app
```

Acesse a aplicação em:

http://localhost:8080

## Execução pelo Docker Hub

Também é possível executar a aplicação sem construir a imagem localmente:

```bash
docker run -d --name nullboard -p 8080:80 eduthek1ng/nullboard-app:1.0
```

Imagem publicada:

https://hub.docker.com/r/eduthek1ng/nullboard-app

## Armazenamento de dados

Os quadros e tarefas são armazenados utilizando o localStorage do navegador. Não é necessário configurar um banco de dados externo.

## Etapas 1 e 4 — Análise e execução da aplicação

### Etapa 1 — Análise e execução original (sem Docker)

Inicialmente, foi realizada a análise da aplicação original Nullboard, disponível no GitHub.

**Repositório original:**

[https://github.com/apankrat/nullboard](https://github.com/apankrat/nullboard)

**Tecnologias e recursos identificados:**

- HTML, CSS e JavaScript.
- jQuery 3.6.0.
- localStorage para armazenamento dos quadros e tarefas.
- Arquivos adicionais de fontes, imagens e ícones.

**Clonagem do repositório:**

```bash
git clone https://github.com/apankrat/nullboard.git
```

Após a clonagem, foi acessada a pasta do projeto para verificar seus arquivos e dependências:

```powershell
cd .\nullboard\
ls
ls .\extras\
```

**Execução sem Docker:**

No Windows, a aplicação foi aberta diretamente no navegador utilizando:

```powershell
Start-Process .\nullboard.html
```

A aplicação foi executada normalmente e suas funcionalidades foram testadas diretamente no navegador, sem a necessidade de Docker ou de um servidor de aplicação.

### Etapa 4 — Teste em ambiente independente (Docker)

Nesta etapa, foi utilizada a imagem publicada no Docker Hub para executar o Nullboard em um container independente.

**Download da imagem:**

```bash
docker pull eduthek1ng/nullboard-app:1.0
```

Para verificar as imagens disponíveis localmente:

```bash
docker images
```

**Verificação da porta exposta:**

```bash
docker image inspect eduthek1ng/nullboard-app:1.0 --format='{{json .Config.ExposedPorts}}'
```

O resultado identificou a porta `80/tcp`.

**Criação e execução do container:**

```bash
docker run -d --name nullboard -p 8080:80 eduthek1ng/nullboard-app:1.0
```

Nesse comando:
- `-d`: executa o container em segundo plano.
- `--name nullboard`: define o nome do container.
- `-p 8080:80`: mapeia a porta 8080 do computador para a porta 80 do container.

**Verificação do container:**

```bash
docker ps
```

O comando confirmou que o container estava em execução, com status `Up` e a porta `8080` disponível para acesso.

**Acesso à aplicação:**

Com o container iniciado, a aplicação foi acessada pelo navegador através do endereço:

[http://localhost:8080](http://localhost:8080)

O Nullboard abriu normalmente e foram realizados testes em suas funcionalidades.

Também foi verificada a permanência das alterações após atualizar a página, confirmando que os dados continuavam disponíveis no navegador.

**Resultado:** a aplicação foi executada com sucesso tanto diretamente pelo navegador, sem Docker, quanto por meio de um container utilizando a imagem publicada no Docker Hub.

## Licença

A licença original da aplicação foi preservada no repositório.
