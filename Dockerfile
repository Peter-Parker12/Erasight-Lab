# Static site served by nginx. Only the site files are copied in (see .dockerignore).
FROM nginx:1.27-alpine

COPY index.html styles.css /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY pilots/ /usr/share/nginx/html/pilots/

EXPOSE 80
