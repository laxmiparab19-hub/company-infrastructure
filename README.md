#Company Infrastructure - DevOps 1 End Term Project 

###Project Overview
<<<<<<< HEAD
This project demonstrates automated deployment and management of a Flask web application on Ubuntu using DevOps tools, following production-style infrastructure practices.

This application is served using Gunicorn as  the application server and Nginx as a reverse proxy. Systemd manages the application as a background service 

### Technologies Used
-Ubuntu 24.04 LTS
-Python and Flask 
-Gunicorn
-Nginx
-Systemd
-UFW Firewall
-Bash Scripting
-Git and Github

## Project Structure
- app/ - Flask application and HTML template 
- config/ -Systemd, Nginx and environment configuration
- scripts/ -Monitoring script 
- docs/ - Project documentation
- setup.sh/ - Automated setup  script

#Application Endpoints 
- '/' - Main application homepage
- '/health' - Application health check

## Deployment Architecture
1. User sends an HTTP request
2. Nginx receives the request on port 80.
3. Nginx forwards it to Gunicorn on 127.0.0.1:5000
4. Gunicorn runs the Flask application
5. Flask returns the response through Nginx

##Security
- Dedicated Linux service user: companyapp
- UFW firewall configured to allow SSH, HTTP and HTTPS
- Gunicorn listens only on a localhost.

## Monitoring and Automation
- 'scripts/monitor.sh' checks disks, memory, CPU and application health.
- 'setup.sh' automates installations and deployment configuration.

##how to run
'''bash
chmod +x setup.sh
./setup.sh

Health Check 
curl http://127.0.0.1/health

Author
Laxmi Parab
DevOps1 EndTerm Project



