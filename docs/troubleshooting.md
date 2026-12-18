# Troubleshooting Documentation 

### 1. Nginx Default Page Appeared

**Problem:** When accessing the application using curl, the default Nginx welcome page appeared instead of the Flask application

**Cause:** Both the default Nginx site and the company-infrastructure site were enabled.

**Solutions:**
- Removed the default Nginx site symlink.
- Tested the Nginx configuration using 'sudo nginx -t'.
- Reloaded Nginx using 'sudo systemctl reload nginx'.

**Verification:**
'''bash 
curl http://127.0.0.1/

### 2. Systemd Environment File Error 
Problem: the application service failed to start because the environment file could not be found 

Cause : the EnvironmentFile path in the systemd service configuratiopn did not match the actual filename 

solution:
check the service configuratio.
corrected the EnvironmentFile path to:

/opt/company-infrastructure/config/company-infrastructure.env

reloaded systemd using sudo systemtl daemon reload
restarted the application service 
then verified 

### 3. Application Health Check 
Problem: Application availability needed to be verified 
Solution: Used the health endpoint through Nginx 

verify and then expected output was 
{"status":"healthy"}

### 4. Network Connectivity
The ping test returned 4 packages received with 0% packet loss. DNS resolution returned an answer section, and the HTTP request returned a successful response 

### 5. Firewall Configuration
Problem: The firewall was initially inactive 
Solutio: Configured UFW to allow OpenSSH, HTTP and HTTPS before enabling it 
then verified 
then required rules were listed as allowed
