#!/bin/bash
set -e 

echo "Starting Company Infrastructure setup..."
if [ ! -f "app/app.py" ] || [ ! -f "app/requirements.txt" ] || [ ! -f "config/company-infrastructure.service" ] || [ ! -f "config/nginx.conf" ]; then
    echo "ERROR: Required project files are missing."
    exit 1
fi

echo "Project files verified."

#Update system packages 
sudo apt update 

#Install required packages
sudo apt install -y python3 python3-venv python3-pip nginx curl git

#Create service user oif it does not exist
if ! id companyapp >/dev/null 2>&1; then
    sudo adduser --system --group --home /opt/company-infrastructure companyapp
fi

#Create deployment directory
sudo mkdir -p /opt/company-infrastructure

#Copy application and configuration files 
sudo cp -r app config /opt/company-infrastructure/

#Set ownership
sudo chown -R companyapp:companyapp /opt/company-infrastructure

#Create Python virtual environment
sudo -u companyapp python3 -m venv /opt/company-infrastructure/.venv

#Install Python dependencies 
sudo -u companyapp /opt/company-infrastructure/.venv/bin/pip install -r /opt/company-infrastructure/app/requirement

#Configure systemd service
sudo cp config/company-infrastructure.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now company-infrastructure

#Configure Nginx 
sudo cp config/nginx.conf /etc/nginx/sites-available/company-infrastructure
sudo ln -sf /etcnginx/sites-available/company-infrastructure /etc/nginx/sites-enabled/company-infrastructure
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t 
sudo systemctl restart nginx

#Configure firewall
sudo ufw allow OpenSSH
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

echo "Company Infrastructure setup completed!"
