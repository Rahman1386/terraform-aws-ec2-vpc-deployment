# Automated AWS EC2 & VPC Deployment using Terraform

An Infrastructure as Code (IaC) project that provisions a custom AWS VPC network and deploys a Python Flask web application onto an Ubuntu EC2 instance automatically using Terraform.

## Architecture Overview
* **Networking:** Custom AWS VPC, Public Subnet (`map_public_ip_on_launch`), Internet Gateway, and Route Table (`0.0.0.0/0`).
* **Security:** AWS Security Group allowing inbound SSH (Port 22) and HTTP (Port 80), plus automated SSH key pair registration (`aws_key_pair`).
* **Compute & Automation:** Ubuntu EC2 instance (`t3.micro`) configured automatically via Terraform `file` and `remote-exec` provisioners to install Flask and run the web app in the background.

## Project Structure
* `main.tf` — Terraform configuration (VPC, Subnet, IGW, Security Group, Key Pair, EC2)
* `app.py` — Python Flask web application (Login interface)
* `.gitignore` — Excludes Terraform state files and local keys

## How to Run
1. Run `terraform init` to download the AWS provider.
2. Run `terraform apply -auto-approve` to create the AWS resources and start the Flask server.
3. Open `http://<EC2_PUBLIC_IP>` in your browser to view the application.
4. Run `terraform destroy -auto-approve` when finished to clean up all AWS resources.
