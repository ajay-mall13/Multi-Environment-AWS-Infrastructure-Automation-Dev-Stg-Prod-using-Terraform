#!/bin/bash
# Update system packages
sudo apt-get update -y

# Install Nginx
sudo apt-get install -y nginx

# Start Nginx service
sudo systemctl start nginx
sudo systemctl enable nginx

# Create a custom index page
echo "<h1>Welcome to Terraform Deployed Instance</h1>" | sudo tee /var/www/html/index.html
echo "<p>Environment: $(hostname)</p>" | sudo tee -a /var/www/html/index.html
echo "<p>Instance deployed via Terraform</p>" | sudo tee -a /var/www/html/index.html

# Restart Nginx to apply changes
sudo systemctl restart nginx
