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

## Licença

A licença original da aplicação foi preservada no repositório.