# Multi-Cloud Kubernetes Infrastructure (IaaS Layer)

This repository contains an **Infrastructure as Code (IaC)** implementation using Terraform for the automated deployment of the base infrastructure required for a Kubernetes cluster. The design supports provisioning compute and networking resources across heterogeneous environments, including **AWS, Azure, Google Cloud, OpenStack, and VMware vSphere**.

## Cluster Architecture

The deployment standardizes a production-oriented topology:

* **Control Plane (Masters):** 3 Nodes (Medium size)
* **Data Plane (Workers):** 5 Nodes (Large size – 4 vCPU, 16 GB RAM)

![Kubernetes Architecture](img/cluster_k8s.jpg)

## Design Principles

The infrastructure has been designed around the following technical principles:

1. **Fault Tolerance and Quorum:** Kubernetes relies on `etcd` to store cluster state. Using an odd number of control plane nodes ensures quorum and avoids split-brain scenarios. With **3 masters**, the cluster remains operational even if one node fails.

2. **High Availability:** Redundant control plane nodes help maintain Kubernetes API availability and allow rolling maintenance operations with no service interruption.

3. **Scalability and Load Distribution:** Having **5 workers** enables balanced workload scheduling and provides enough capacity for rolling updates, traffic peaks, and future expansion.

4. **Cloud Agnostic Deployment:** The code abstracts provider-specific resources, allowing a consistent deployment model across both public cloud and on-premise virtualization platforms.

---

## Infrastructure as Code Operations

Using IaC in this project provides several operational advantages:

* **Automation Ready:** Infrastructure can be integrated into CI/CD pipelines, enabling cluster creation as part of the software delivery lifecycle.

* **Unified Multi-Cloud Management:** A single Terraform codebase is used to manage AWS, Azure, GCP, OpenStack, and VMware environments.

* **Version Control and Auditability:** Infrastructure definitions are stored in Git, making changes traceable and reducing undocumented manual operations.

* **Disaster Recovery:** Full environments (networking + control plane + worker nodes) can be recreated quickly, reducing recovery times.

---

## Repository Structure

This repository provides an automated deployment model for Kubernetes virtual infrastructure. It centralizes the selection of the underlying cloud or virtualization platform using Terraform.

![Kubernetes Deployment Implementation](img/IaC_for_PublicPrivateCloud.jpg)

```text
.
├── main.tf                 # Main orchestrator (cloud selector)
├── variables.tf            # Scaling definitions (3+5) and instance types
├── outputs.tf              # IP outputs for Ansible inventory
└── modules/
    ├── azure/              # Azure VMs and NSG resources
    ├── gcp/                # GCP instances and firewall rules
    ├── aws/                # EC2 resources and security groups
    ├── openstack/          # OpenStack instances and security groups
    └── vsphere/            # VM provisioning from vCenter templates
```

## Usage Guide

1. **Configure credentials**  
   Export the required provider environment variables (for example `ARM_CLIENT_ID` for Azure or `GOOGLE_CREDENTIALS` for GCP).

2. **Initialize Terraform**

```bash
terraform init
```

3. **Deploy**

```bash
# Example deployment on Azure
terraform apply -var="target_cloud=azure" -var="image_id=[IMAGE_ID]"
```
