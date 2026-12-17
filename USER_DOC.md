# Understand what services are provided by the stack.
On this website, you can comments and posts. You can also read some articles.
Here, your data are stored with mariadb.

# Start and stop the project.
<u>In order to start the project</u> :

You have to open a terminal and do :

    make

<u>In order to stop the project</u> :

You have to write:

    make stop

Then, if you need, you can close the terminal.

# Access the website and the administration panel.
To access the website, open a browser and put in the searching bar:

    https://afons.42.fr

Now, you are on the website. In order to access the administration panel:

    https://afons.42.fr/wp-admin

and login with your admin login and password.

# Locate and manage credentials.
You can modify your profile, top right with your settings. [???]

# Check that the services are running correctly.
Open a terminal and write:

    make status

Now, you see those are running, since when and on which port.

If you want to see all of dockers write:

    make status_all
