# Terraform + LocalStack + Ansible Integration Lab

An end-to-end Infrastructure-as-Code (IaC) and Configuration Management lab demonstrating dynamic inventory bridging between **Terraform (on LocalStack)** and **Ansible**.

## Architecture & Workflow
1. **Provisioning (Terraform + LocalStack):** Provisions an AWS EC2 instance (`t3.micro`) locally via LocalStack and extracts live instance metadata (`private_ip` and resource tags).
2. **Dynamic Bridge (`local_file`):** Automatically generates an Ansible inventory file (`dynamic_inventory.ini`) from Terraform state without hardcoding IPs.
3. **Configuration Management (Ansible):** Bootstraps Python via `ansible.builtin.raw` on minimal Ubuntu targets, configures Nginx idempotently, renders dynamic HTML using **Jinja2 templates** + Ansible Facts, and triggers service restarts via **Handlers**.
