# Terraform

Terraform is the preferred Infrastructure as Code tool for repeatable AWS sandbox labs.

## Conventions

- Describe the lab objective, supported AWS region and prerequisites.
- Keep infrastructure and supporting scripts organized.
- Document deployment, verification and cleanup.
- Publish only sanitized, reusable source code.
- Do not commit Terraform state, sensitive variable files or credentials.

## Standard command sequence

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
# Follow the lab's verification instructions.
terraform destroy
```

Review the plan and sandbox limitations before applying or destroying resources. Use the [lab documentation template](../guides/lab-template.md) for the associated documentation.
