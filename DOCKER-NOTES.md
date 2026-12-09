
# Setup notes:

cp .env.example .env
docker compose up -d --build

# NOTES

- Multistage build is used to isolate the build stage from the production which makes the final image smaller, faster and more secure.
- ... && \ is used to join multiple lines under the same command instead of repeating it(It tells docker to ignore the new line and excute the statements as if they were on the same line)
- daemon off; setting in the nginx configurations is to make sure it doesn't work only in the background as a daemon so docker wouldn't miss it
- Writing with your own nginx.conf is the standard, cleanest way to configure Nginx in Docker because you only need to write the server { ... } block




# build context before adding .dockerignore
``` 
[internal] load build context                                                                                                                                0.0s
 => => transferring context: 3.08kB

 ```

 # build context after adding .dockerignore

 ```
  => [internal] load build context                                       0.0s
 => => transferring context: 157B
 ```

- To make sure the docker-compose.yml file has no syntax error and then excuting the instructions inside it.
 docker compose config -q && docker compose up -d --build

- To make sure the runtime variables were injected by envsubst

 docker compose exec web cat /etc/nginx/conf.d/default.conf

 docker compose exec(to run a command inside an already running contauner)


 curl -I http://localhost:8080
 curl -I http://localhost:8080/missing
 curl -I http://localhost:8080/404.html
 docker compose down && docker compose up -d
docker compose exec web cat /var/log/nginx/access.log

envsubst ( for environemnt ) substitue and is a linux command line utility that replaces environment variable place holders with their actual values and prints them

grep ( global regular expression print )is a linux text-search tool that scans input or files for a specifc pattern and prints only matching lines

- 