# A small web server with the catalogue in it. Runs without root, on port 8080.
FROM nginxinc/nginx-unprivileged:stable-alpine
LABEL org.opencontainers.image.source="https://github.com/pernemark/ui-shelf" \
      org.opencontainers.image.title="UI shelf" \
      org.opencontainers.image.description="Ready-made ideas for better websites, apps and shops, with demos"
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html
EXPOSE 8080
