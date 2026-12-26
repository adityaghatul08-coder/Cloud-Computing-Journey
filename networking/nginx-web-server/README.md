# NGINX Web Server

## Overview

A simple web server setup using NGINX on Ubuntu. The purpose of this project is to understand how a website is hosted and accessed through a browser.

## Objective

- Learn how a web server works.
- Host a simple HTML website.
- Understand HTTP requests and responses.
- Check active ports and server connectivity.

## Tools Used

- Ubuntu
- NGINX
- HTML
- Git

## Installation

```bash
sudo apt update
sudo apt install nginx -y
```

## Start the Server

```bash
sudo service nginx start
```

## Check Server Status

```bash
sudo service nginx status
```

## Website Deployment

Created a simple HTML page and copied it to the NGINX default web directory.

```bash
sudo cp index.html /var/www/html/index.html
sudo service nginx reload
```

## Network Testing

Check whether port 80 is listening.

```bash
sudo ss -ltnp | grep ':80'
```

Check the HTTP response.

```bash
curl -I http://localhost
```

## Architecture

```text
Browser → Port 80 → NGINX → HTML Page
```

## What I Learned

- How to install and manage a web server.
- How HTTP communication works.
- How to check listening ports.
- How to deploy a static website on Linux.

## Expected Result

The website is accessible through `http://localhost` and returns an HTTP 200 OK response.

## Future Improvements

- HTTPS configuration
- Reverse proxy
- Docker deployment
- AWS EC2 deployment

## Website Output

![NGINX Website](nginx.png)
