FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y nginx && \
    rm -f /etc/nginx/sites-enabled/default && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY index.html /var/www/html/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]