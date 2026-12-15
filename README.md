*This project has been created as part of the 42 curriculum by afons*

# Description
## Virtual Machines vs Docker
### Docker

Docker is lighter in memory and faster to set up because it takes only what applications need and shares the OS of the host. It does not have a graphic interface.

Docker is useful to have the same configuration as the others thanks to containers.

### Virtual Machines

Virtual Machines take a complete OS and have a graphic interface. It allows testing applications or others with different OS thanks to its variability of OS. It allows us to isolate the applications (in the case they are dangerous) and simulate attacks.

## Secrets vs Environment Variables
### Secrets
Secrets are made to store sensible data like API keys, etc.

### Environment Variables
Environment variables are useful to give parameters of configuration to the application. That is why we are using this in this project.

## Docker Network vs Host Network
### Docker Network
Docker creates an isolated virtual network for containers. Each container has its own IP address and communicates with the outside through the host machine network.

### Host Network
The container uses the host machine network. It doesn't have its own isolated network with an IP for each container.

## Docker Volumes vs Bind Mounts
### Docker Volumes
A volume is a storage space managed by Docker. Docker takes care of its creation, location and life cycle.

### Bind Mounts
A Bind Mount allows you to directly mount a folder or file from the host machine in a container. Unlike volumes, Docker does not manage storage.


# Instructions
Open a terminal and write: 

	make

Then, open Firefox and enter: https://afons.42.fr

if you want to login, go at: https://afons.42.fr/wp-admin.php

To stop the website, do
	
	make stop


# Resources
## Documentation

I used the official docker website (https://docs.docker.com/c/dev/) and its documentation, for exemple for mariadb (https://hub.docker.com/_/mariadb).

I used a lot of peer to peer as well.

## AI Usage
I used Claude for some bugs that I did not understand even with documentations or peer-to-peer.