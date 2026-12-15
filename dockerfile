# Utiliza o Nginx com Alpine Linux como imagem base
FROM nginx:alpine

# Define o diretorio de trabalho
WORKDIR /usr/share/nginx/html

# Copia a pagina principal da aplicacao
COPY nullboard.html index.html

# Copia os recursos auxiliares da aplicacao
COPY extras/ ./extras/

# Preserva a licenca original
COPY LICENSE ./LICENSE

# Informa a porta utilizada pelo servidor
EXPOSE 80

# Inicia o servidor Nginx em primeiro plano
CMD ["nginx", "-g", "daemon off;"]