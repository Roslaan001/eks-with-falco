# EKS Falco

Deploys an AWS EKS cluster with a VPC, then installs Falco (with Falcosidekick and optional Web UI) via Helm.

**What’s Included**
- VPC with public/private subnets
- EKS cluster + managed node group
- Falco Helm release
- Falcosidekick with Telegram output
- Falcosidekick Web UI (optional)

**Project Files**
- `vpc.tf`: VPC module
- `eks.tf`: EKS cluster + node group
- `falco.tf`: Helm release for Falco
- `values.yaml.tpl`: Falco/Falcosidekick values
- `terraform.tfvars`: variable values

## Prerequisites
- Terraform
- AWS CLI configured with credentials and default region
- kubectl

## Configure
Edit `terraform.tfvars`:
- `name`
- `cidr`
- `private_subnets`
- `public_subnets`
- `cluster_name`
- `instance_type`

Edit `values.yaml.tpl` for Falcosidekick:
- `falcosidekick.config.telegram.chatid`
- `falcosidekick.config.telegram.token`

If using the Web UI, ensure Redis has storage configured:
- Set `falcosidekick.webui.redis.storageClass` and `falcosidekick.webui.redis.storageSize`
- Or set `falcosidekick.webui.redis.storageEnabled: false` to disable persistence

## Deploy
```bash
terraform init
terraform plan -out tfplan
terraform apply tfplan
```

## Verify
```bash
kubectl get pods -n falco
```

## Cleanup
```bash
terraform destroy
```

## Notes
- For EKS authentication, Terraform’s Helm provider uses `aws eks get-token`, so your AWS CLI profile must have access to the cluster.
- Avoid committing secrets in `values.yaml.tpl`. Consider using Kubernetes Secrets for Telegram tokens.
