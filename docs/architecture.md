# AutoInfra – System Architecture

## 1. Overview

AutoInfra automates AWS infrastructure deployment, web server configuration, and monitoring using Terraform, Ansible, and Nagios.

## 2. Architecture Diagram

```mermaid
flowchart TD
    A["WSL Ubuntu Control Machine"]
    A --> B["Terraform"]
    B --> C["AWS Cloud"]
    C --> D["EC2 Ubuntu Web Server"]
    A --> E["Ansible"]
    E -->|"SSH"| D
    D --> F["Nginx"]
    F --> G["AutoInfra Website"]
    A --> H["Nagios Core"]
    H -->|"ICMP Monitoring"| D
    H -->|"HTTP Monitoring"| F

3. Component Responsibilities
Component	Responsibility
WSL Ubuntu	Local control machine
Terraform	Provisions AWS infrastructure
AWS EC2	Hosts the web server
Ansible	Installs and configures Nginx
Nginx	Serves the website
Nagios Core	Monitors host and HTTP availability

4. Execution Workflow
1. Terraform provisions the EC2 instance and security group.
2. Ansible connects to EC2 through SSH.
3. Ansible installs Nginx and deploys the website.
4. Nagios monitors EC2 connectivity and HTTP availability.
5. If Nginx stops, Nagios detects an HTTP failure.
6. Ansible restarts Nginx and Nagios detects recovery.
5. Monitoring Design
- Host monitoring: ICMP ping check.
- Service monitoring: HTTP check on port 80.
- Healthy state: UP / OK.
- Failure state: DOWN / CRITICAL, depending on the failed check.
- Recovery state: UP / OK after service restoration.

Then ensure the remaining headings are formatted like this:

```markdown
## 3. Component Responsibilities

| Component | Responsibility |
|---|---|
| WSL Ubuntu | Local control machine |
| Terraform | Provisions AWS infrastructure |
| AWS EC2 | Hosts the web server |
| Ansible | Installs and configures Nginx |
| Nginx | Serves the website |
| Nagios Core | Monitors host and HTTP availability |

## 4. Execution Workflow

## 5. Monitoring Design
