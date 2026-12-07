*This project has been created as part of the 42 curriculum by afons*

# Description
## Virtual Machines vs Docker
### Docker

Docker is lighter in memory and faster to set up because it takes only what applications need and shares the OS of the host. It does not have a graphic interface.

Docker is useful to have the same configuration as the others thanks to containers.

### Virtual Machines

Virtual Machines take a complete OS and have a graphic interface. It allows testing applications or others with different OS thanks to its variability of OS. It allows us to isolate the applications (in the case they are dangerous) and simulate attacks.

## Secrets vs Environment Variables


## Docker Network vs Host Network


## Docker Volumes vs Bind Mounts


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