FROM fedora:latest

RUN dnf -y update && \
    dnf -y install nginx && \
    dnf clean all

COPY html/ /usr/share/nginx/html/

CMD ["nginx", "-g", "daemon off;"]