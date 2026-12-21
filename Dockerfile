FROM nginxinc/nginx-unprivileged:alpine

# Sitio estático: sin build. Se sirve tal cual.
# uid=101 (nginx) debe poder leer HTML, assets y la config.
USER root
COPY index.html tecnica.html og.png /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf
RUN chown 101:101 /usr/share/nginx/html/index.html \
        /usr/share/nginx/html/tecnica.html \
        /usr/share/nginx/html/og.png \
        /etc/nginx/conf.d/default.conf \
    && chmod 644 /usr/share/nginx/html/index.html \
        /usr/share/nginx/html/tecnica.html \
        /usr/share/nginx/html/og.png \
        /etc/nginx/conf.d/default.conf
USER 101

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -fsS http://127.0.0.1:8080/ >/dev/null || exit 1

CMD ["nginx", "-g", "daemon off;"]
