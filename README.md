# AutoInfra – Automated Infrastructure Deployment and Monitoring System

## Project Overview

AutoInfra is an automated infrastructure deployment, configuration management, and monitoring system built using Terraform, Ansible, AWS EC2, Nginx, and Nagios.

The project demonstrates how cloud infrastructure can be provisioned automatically, configured consistently, and continuously monitored. It also demonstrates failure detection and service recovery.

## Architecture

1. **Terraform:** Provisions AWS infrastructure and configures security groups.
2. **AWS EC2:** Hosts the Ubuntu Linux web server.
3. **Ansible:** Automates server configuration and software installation.
4. **Nginx:** Hosts the AutoInfra website.
5. **Nagios Core:** Monitors EC2 host availability and HTTP service health.

## Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS EC2 | Cloud infrastructure |
| AWS Security Groups | Network access control |
| Ansible | Configuration management |
| Ubuntu | Operating system |
| Nginx | Web server |
| Nagios Core | Infrastructure monitoring |
| WSL Ubuntu | Local control machine |

## Project Structure

```text
AutoInfra/
├── ansible/
│   ├── inventory.ini
│   └── setup-webserver.yml
├── terraform/
│   ├── main.tf
│   └── .terraform.lock.hcl
├── website/
│   └── index.html
├── docs/
├── screenshots/
├── .gitignore
└── README.md
```

## Implementation Workflow

1. Provision AWS infrastructure using Terraform.
2. Configure SSH, HTTP, and ICMP security-group rules.
3. Connect to the EC2 instance using Ansible.
4. Install and configure Nginx automatically.
5. Deploy the website using an Ansible playbook.
6. Configure Nagios to monitor the EC2 host and HTTP service.
7. Simulate an Nginx failure and observe Nagios alerts.
8. Restore Nginx using Ansible and verify monitoring recovery.

## Monitoring and Testing

The project includes a failure-and-recovery demonstration:

- Normal operation: Nagios reports the host UP and HTTP service OK.
- Failure simulation: Nginx is stopped, causing the HTTP check to report CRITICAL.
- Recovery: Ansible restarts Nginx, and Nagios reports HTTP OK again.

Verified results include:

- Ansible connectivity test: SUCCESS (`pong`).
- Website response: HTTP 200 OK.
- Nagios host check: PING OK.
- Nagios HTTP check: HTTP OK.
- Failure detection and service recovery successfully demonstrated.

## Prerequisites

- AWS account with appropriate EC2 permissions.
- Ubuntu on WSL or a Linux control machine.
- Terraform.
- Ansible.
- AWS CLI.
- SSH key pair.
- Nagios Core and Nagios plugins.

## Deployment

### Terraform

```bash
cd terraform
terraform init
terraform validate
terraform plan
terraform apply
```

### Ansible

Configure `ansible/inventory.ini` with your EC2 public IP and SSH private-key path.

Then execute:

```bash
cd ansible
ansible -i inventory.ini webservers -m ping
ansible-playbook -i inventory.ini setup-webserver.yml
```

### Monitoring

Open the Nagios dashboard:

```text
http://localhost/nagios4/
```

## Failure and Recovery Testing

Stop Nginx:

```bash
ansible -i inventory.ini webservers -b -m service -a "name=nginx state=stopped"
```

Restore Nginx:

```bash
ansible -i inventory.ini webservers -b -m service -a "name=nginx state=started"
```

Verify website availability:

```bash
curl -I http://YOUR_EC2_PUBLIC_IP
```

## Cleanup

After completing testing and documentation, remove the AWS infrastructure created by Terraform:

```bash
cd terraform
terraform destroy
```

Review the proposed resources before confirming destruction.

## Author

**Rajat Kumar Sahu**

GitHub: [@rajat0128](https://github.com/rajat0128)

## Academic Project

INT333 – DevOps / Advanced Configuration Management

This project demonstrates practical implementation of Infrastructure as Code, configuration automation, cloud deployment, monitoring, and recovery.
