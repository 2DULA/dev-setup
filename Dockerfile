FROM node:22-alpine AS builder

WORKDIR /app

COPY static-site/index.html static-site/404.html static-site/style.css static-site/script.js ./

RUN mkdir -p /dist && \
    cp index.html /dist/index.html && \
    cp 404.html /dist/404.html && \
    npx --yes esbuild script.js --minify --outfile=/dist/script.js && \
    npx --yes esbuild style.css --minify --outfile=/dist/style.css 

FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*
#deletes Ngnix degault welcome page

COPY --from=builder /dist/ /usr/share/nginx/html/
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]