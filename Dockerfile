FROM nginx:alpine

# Copia a pagina estatica
COPY index.html /usr/share/nginx/html/index.html

# Sobrescreve config nginx pra escutar em 6001 (regra TRIDEV: apps >= 6001)
RUN sed -i 's/listen       80;/listen       6001;/' /etc/nginx/conf.d/default.conf \
    && sed -i 's/listen  \[::\]:80;/listen  \[::\]:6001;/' /etc/nginx/conf.d/default.conf

EXPOSE 6001

CMD ["nginx", "-g", "daemon off;"]