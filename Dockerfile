# ── Etapa única: servidor Nginx ligero ──────────────────────────────────────
FROM nginx:1.27-alpine

# Metadatos del proyecto
LABEL maintainer="José Ángel Molina & Jhoan Esteban Ramírez"
LABEL description="Hello World – página estática servida con Nginx"
LABEL version="1.0"

# Eliminar la config por defecto de Nginx
RUN rm /etc/nginx/conf.d/default.conf

# Copiar nuestra configuración personalizada
COPY nginx.conf /etc/nginx/conf.d/app.conf

# Copiar los archivos estáticos del sitio
COPY index.html /usr/share/nginx/html/index.html

# Exponer el puerto HTTP
EXPOSE 80

# Healthcheck: verifica que Nginx responde correctamente
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost/ || exit 1

# Nginx se ejecuta en primer plano para que Docker lo gestione
CMD ["nginx", "-g", "daemon off;"]
