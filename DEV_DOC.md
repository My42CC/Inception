# Set up the environment from scratch (prerequisites, configuration files, secrets).

First, you need to install Docker. 

You also need to:

    nano /etc/hosts

When the file is open, add :

    127.0.0.1 afons.42.fr

It will allow to redirige request at this IP to this adress.

When all of this is setup, you can create a .env with : 
 - MYSQL_DATABASE
 - MYSQL_USE
 - MYSQL_PASSWORD
 - WP_URL
 - WP_PATH
 - WP_LANGUAGE
 - WP_TITLEY
 - WP_ADMIN_USER
 - WP_ADMIN_PASSWORD
 - WP_ADMIN_EMAIL
 - WP_USER
 - WP_PASSWORD
 - WP_USER_EMAIL

# Build and launch the project using the Makefile and Docker Compose.
You can do by two ways:

1. Using my Makefile and all is automatic
        
        make

2. Doing by yourself.

        docker compose -f ./srcs/docker-compose.yml up --build -d
 
# Use relevant commands to manage the containers and volumes.
## Start and stop multiple containers

To start all dockers:
    
    docker compose -f ./srcs/docker-compose.yml up --build -d

To stop all dockers:

    docker compose -f ./srcs/docker-compose.yml stop

## Start and stop just one container
To start just one container (you must to be in the right folder):

    docker build -t [name] .
    docker run -d -p [port] [name]

To stop just one container (you must to be in the right folder):

    docker stop [name]

## Remove volumes
For one volume:

    docker rm -v [name]

For whole volumes:

    docker compose down -v

## Check status of containers
To see which one are running:

    docker ps

To see status of all containers:

    dockers ps -a

Or if you are with my Makefile:

    make status
    make status_all

## To enter in command of container 

    docker exec -it [name] [command]
        exemple: docker exec -it nginx bash

# Identify where the project data is stored and how it persists.

Data are stored in /home/afons/data. Each container has its folder where its data are stored.
It persists thanks to those folders that are not removed when the docker stops.
