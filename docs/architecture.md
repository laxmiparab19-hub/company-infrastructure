## System Achitecture

## Architecture Diagram
'''text 
       USER / CLIENT
            |
            | HTTP Request (Port 80)
            v
        NGINX WEB SERVER
            |
            | Reverse Proxy
            v
    GUNICORN APPLICATION SERVER
       (127.0.0.1:5000)
            |
            v
     FLASK APPLICATION
            |
     ------------------
      |             |
      v             v
   Homepage      /health
      |             |
     ------------------
             |
             v
        HTTP RESPONSE 
             |
             V
       USER / CLIENT
 
## ComponentDescription 
1. User/Client-Sends HTTP request to the server 
2. Nginx-Receives incoming request on port 80and forward themm to gunicorn 
3. Gunicorn-Runs the Flask application using two work processor 
4. Flask-Processes request and provides the homepageand health check endpoints 
5. Systemd-Manages the Application as a background service
6. UFW-Controls incoming network traffic and allows SSH,HTTP&HTTPS

### REquest Flow 
When a user visits the application, therequest reaches Nginx through HTTP. Nginx forward it to gunicorn running locally on port 5000, gunicorn passes the request to flask, which generates the response and sends it back through Nginx to the user 

### Security Design
Gunicorn listens only on the localhost interface. This prevents the external access to the application server 
 
