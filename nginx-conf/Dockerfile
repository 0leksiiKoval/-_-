FROM nginx:alpine
RUN apk add --no-cache openssl
COPY koval-ssl.sh /usr/local/bin/
CMD ["sh", "/usr/local/bin/koval-ssl.sh"]
