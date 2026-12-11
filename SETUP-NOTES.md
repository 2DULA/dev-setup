# Notes for setup

**Extensions:**

- Python Indent: For correct python indentation when the code is saved
- Prettier: Code formatting for a more tidy look
- Solarized: For a different and refreshing theme
- Vscode-pets: Adds a small animal to the code editor
- Peacock: Gives each window a unique color

**Settings:**

- Changed the cursor animation style from blink => expand
- Cursor Smooth Caret Animation on smoothes the typing animation
- Word wrap on makes the text responsive with scaling vscode window

## Code used

1. **Installed Vscode and git for windows**

2. **Installing WSL& Ubuntu:** 'wsl --install -d Ubuntu24.04'

3. **Updating packages:** 'sudo apt update'

4. **Installing python3.11:** 'sudo add-apt-repository ppa:deadsnakes/ppa' => 'sudo apt update' = > 'sudo apt install python3.11'

5. **installing pip3** 'sudo apt install python3-pip'

6. **installing virtual environment** 'sudo apt install python3-venv'

   _Forgetting to use 'sudo' command to install venv raised an error(Permission denied)_

7. **Generating a SSH key** 'ssh-keygen -t ed25519 -C -httpsdula@gmail.com-

### One problem faced
* Python was already installed on my machine with version 3.12.3 
   to set it to 3.11, I created .bash_aliases file using 'nano .bash_aliases' then copied 

   'if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
   fi'

   into .bashrc to ensure the script is loaded each time I start a new shell session
   then 'source ~/.bashrc' to restart the session and apply the changes

---------------------------------------------------------------------------------------------

# Docker(Multi-Stage)

## Setup notes:

```
cp .env.example .env
docker compose up -d --build
```
## Pinging http://localhost:8080 on a clean clone 
```
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Form</title>
    <link rel="stylesheet" href="style.css">
    <script src="script.js" defer> </script>
</head>

<body>
    <main class="container">

        <h1>Apply Form</h1>

        <p>Hi, My name is Mohamed Adil and I like coding.</p>
        <p>Apply to be my friend!</p>

        <form novalidate>
            <div class="form-group">
                <label for="fname">First Name:</label>
                <input type="text" id="fname" name="fname">
                <span id="firstNameError" style="color: red; font-size: 13px;"></span>
            </div>
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email">
                <span id="emailError" style="color: red; font-size: 13px"></span>
            </div>
            <input type="submit" value="Submit">
        </form>
        <p id="confirmation" style="color: green;"></p>

</body>
</main>
```


## Build Context 

```
docker build --no-cache -t week1-nginx:multistage .
```
- Before adding .dockerignore
``` 
[internal] load build context                                                                                                                                0.0s
 => => transferring context: 3.08kB

 ```

 - After adding .dockerignore

 ```
  => [internal] load build context                                       0.0s
 => => transferring context: 157B
 ```

## Explanations

1. The build stage is thrown away becuase we're only copying what we need from it(The compiled static output) into a slim nginx:alipine image discarding anything we don't need(npm, esbuild and raw source files)
2. Nginx's asynchronous, event driven architcure is much more reliable to handle concurent traffic and production compared Python server which is single threaded
3. The container is supposed to be ephemeral(short-lived)and stateless(stores zero permenant data or state) so it can be destroyed, recreated or scaled at any moment.

 
## NOTES

- Multistage build is used to isolate the build stage from the production which makes the final image smaller, faster and more secure.
- ... && \ is used to join multiple lines under the same command instead of repeating it(It tells docker to ignore the new line and excute the statements as if they were on the same line)
- daemon off; setting in the nginx configurations is to make sure it doesn't work only in the background as a daemon so docker wouldn't miss it
- Writing with your own nginx.conf is the standard, cleanest way to configure Nginx in Docker because you only need to write the server { ... } block





- To make sure the docker-compose.yml file has no syntax error and then excuting the instructions inside it.
``` 
docker compose config -q && docker compose up -d --build
```

- To make sure the runtime variables were injected by envsubst

``` 
docker compose exec web cat /etc/nginx/conf.d/default.conf
```
 *docker compose exec(to run a command inside an already running contauner)*

```
 curl -I http://localhost:8080
 curl -I http://localhost:8080/missing
 curl -I http://localhost:8080/404.html
 docker compose down && docker compose up -d
 docker compose exec web cat /var/log/nginx/access.log
 ```

- envsubst ( for environemnt ) substitue and is a linux command line utility that replaces environment variable place holders with their actual values and prints them

- grep ( global regular expression print )is a linux text-search tool that scans input or files for a specifc pattern and prints only matching lines

## Bonus
- Added health check to verify the process is running, not just that the main process is alive

```
docker compose ps -a

```
- Publishing a tag to a registery in Docker Hub

```
docker login
docker tag week1-nginx:multistage 2dula/week1-nginx:multistage
docker push 2dula/week1-nginx:multistage
```

*for testing*
```
docker run --rm -d --name hub-test -p 8081:80 <2dula>/week1-nginx:multistage
curl -I http://localhost:8081 && docker stop hub-test

```

- Creating a make target

```
A make target is named shortcut inside a Makefile that turns multi-step workflows into a single
reproducable command

sudo apt update && sudo apt install make
