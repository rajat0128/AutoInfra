# AutoInfra – Testing and Validation

## 1. Objective

To verify automated infrastructure deployment, web server configuration, and monitoring using Terraform, Ansible, and Nagios.

## 2. Test Cases

| Test | Expected Result | Actual Result |
|---|---|---|
| Terraform validation | Configuration valid | Passed |
| Terraform deployment | EC2 provisioned | Passed |
| Ansible connectivity | Ping successful | Passed |
| Nginx installation | Nginx running | Passed |
| Website access | HTTP 200 OK | Passed |
| Nagios host monitoring | Host UP | Passed |
| Nagios HTTP monitoring | HTTP OK | Passed |
| Stop Nginx | HTTP CRITICAL | Passed |
| Restart Nginx | HTTP OK recovery | Passed |

## 3. Failure Simulation

Command used:

    ansible -i inventory.ini webservers -b -m service -a "name=nginx state=stopped"

Expected outcome:

- Nginx stops on the EC2 instance.
- Website becomes inaccessible.
- Nagios detects an HTTP CRITICAL state.

Observed result:

    HTTP CRITICAL - Unable to open TCP socket

## 4. Recovery Simulation

Command used:

    ansible -i inventory.ini webservers -b -m service -a "name=nginx state=started"

Expected outcome:

- Nginx starts again.
- Website becomes accessible.
- Nagios detects HTTP recovery.

Observed result:

    HTTP OK: HTTP/1.1 200 OK

## 5. Conclusion

The tests demonstrated successful infrastructure provisioning, automated configuration, website deployment, monitoring, failure detection, and service recovery.
