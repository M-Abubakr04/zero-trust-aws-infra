# Zero Trust Architecture on AWS using Terraform

![Zero Trust Architecture](zero_trust_architecture.png)


## Overview
This project demonstrates a **Zero Trust cloud architecture** deployed on AWS using **Terraform**.  
The design follows the principle of **“Never Trust, Always Verify”**, ensuring that no compute resource is directly exposed to the internet.

The application runs on a **private EC2 instance** and is accessed **only through an Application Load Balancer (ALB)**.  
No public IPs, no SSH access, and no flat network trust.

---

## Architecture Diagram (Logical)

Internet  
↓  
Application Load Balancer (Public, Multi-AZ)  
↓  
Target Group  
↓  
Private EC2 Instance (No Public IP)

---

## Key Zero Trust Principles Implemented

### 1. No Direct Network Trust
- EC2 instance is deployed in a **private subnet**
- No inbound access from the internet
- No SSH access enabled

### 2. Application-Level Access
- Traffic flows through:

ALB → Target Group → EC2

- EC2 only accepts traffic from the ALB security group

### 3. Least Privilege Networking
- `0.0.0.0/0` is used **only** on the ALB
- EC2 security group does **not** allow public CIDRs
- Security groups reference each other instead of IP ranges

### 4. Identity-Aware & Portable Infrastructure
- AMIs are dynamically resolved using Terraform data sources
- Infrastructure is reproducible and region-safe

---

## AWS Components Used

- VPC (Custom CIDR)
- Public Subnets (ALB)
- Private Subnets (EC2)
- Application Load Balancer (Multi-AZ)
- Target Group
- EC2 (Amazon Linux 2 – Free Tier)
- Security Groups (Zero Trust rules)
- Terraform (IaC)

---

## Why This Is Zero Trust (Not Traditional VPN-Based)

| Traditional Model | Zero Trust Model |
|---|---|
Network-level access | Application-level access |
VPN exposes internal network | ALB exposes only one app |
Implicit trust | Continuous verification |
Flat network | Segmented network |

---

## Free Tier Safety

- EC2: `t2.micro`
- ALB: Single ALB, minimal listeners
- No NAT Gateway
- No paid identity services

---

## How to Deploy

```bash
terraform init
terraform validate
terraform apply


How to Destroy (Important)

terraform destroy


Note About SDP and ZTNA

This project demonstrates the core principles of Zero Trust architecture using Terraform by isolating EC2 instances in private subnets, enforcing least-privilege security groups, and using an internal Application Load Balancer.

Important: Terraform itself cannot directly implement Software-Defined Perimeter (SDP) or Zero Trust Network Access (ZTNA). These are advanced security frameworks that require specialized services (e.g., Cloudflare Access, ZScaler Private Access, Twingate, or Palo Alto Prisma Access) for identity-aware, device-aware, and context-based access control.