# Terraform — AWS VPC + EKS

Terraform (HCL) for a production-shaped AWS foundation: a VPC with public/private
subnets across 2 AZs, NAT gateway, route tables, security groups, an EKS cluster
with a managed node group in the private subnets, least-privilege IAM roles, and
an example S3 bucket + DynamoDB table for application data.

> Demo / learning project. It creates real, billable AWS resources — run it in a
> personal AWS account only, and destroy it when done. No production claims.

## Stack

- **Terraform** >= 1.5, `hashicorp/aws` ~> 5.0
- **AWS:** VPC, EC2 (EKS nodes), EKS, IAM, S3, DynamoDB, NAT Gateway, CloudWatch
- **CI:** GitHub Actions — `terraform fmt`, `init`, `validate` on every push/PR

## Structure

```
.
├── main.tf            # VPC, subnets, NAT, route tables, SGs, IAM, EKS, S3, DynamoDB, CloudWatch
├── variables.tf       # Project, region, CIDRs, cluster version, node sizing
├── outputs.tf         # VPC / subnet / cluster / bucket outputs + kubeconfig command
├── versions.tf        # Provider pins + (commented) S3 remote-state backend
└── .github/workflows/validate.yml
```

## Run

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan -var environment=dev
terraform apply -var environment=dev
```

Connect to the cluster (command is also an output):

```bash
aws eks update-kubeconfig --region us-east-1 --name tejashiva-demo-dev-eks
kubectl get nodes
```

Tear down when done:

```bash
terraform destroy -var environment=dev
```

## What it proves (vs. my resume)

- **AWS VPC networking:** public/private subnets, route tables, NAT, security
  groups, multi-AZ design — the same VPC/subnet/route-table/IAM work done at
  DentaQuest, Mastercard, and Morgan Stanley.
- **EKS:** cluster + managed node group in private subnets, cluster logging to
  CloudWatch, least-privilege IAM roles with AWS-managed policies.
- **Terraform discipline:** variables, outputs, provider pinning, `fmt` /
  `validate` in CI, remote-state backend stub (S3 + DynamoDB locking).
- **S3 / DynamoDB:** private, versioned, encrypted bucket and a PAY_PER_REQUEST
  table — the S3/DynamoDB/OpenSearch dependency pattern from DentaQuest.
