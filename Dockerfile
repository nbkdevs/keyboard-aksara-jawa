FROM nginxinc/nginx-unprivileged:1.27-alpine
LABEL org.opencontainers.image.title="Keyboard Aksara Jawa" \
      org.opencontainers.image.description="Papan tombol virtual Aksara Jawa (Unicode) berbahasa Indonesia, situs statis." \
      org.opencontainers.image.url="https://alihaksarajawa.id/blog/keyboard-aksara-jawa/" \
      org.opencontainers.image.source="https://github.com/nbkdevs/keyboard-aksara-jawa" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.authors="Alih Aksara Jawa"
COPY web/ /usr/share/nginx/html/
EXPOSE 8080
