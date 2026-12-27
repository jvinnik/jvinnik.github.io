# AWS Security Labs

This catalog organizes hands-on exercises for AWS Certified Security – Specialty (SCS-C03) preparation. V1 establishes the catalog; individual lab instructions and artifacts will be added as separate, verified pages.

| Lab | Focus |
| --- | --- |
| CloudTrail | Audit trails, event logging, log protection |
| CloudWatch | Metrics, logs and agent configuration |
| GuardDuty | Threat detection and sample findings |
| Security Hub | Finding aggregation and security controls |
| Amazon Inspector | Vulnerability scanning and coverage |
| EKS | Kubernetes workload and platform security |
| ECS | Container networking and workload security |
| VPC Flow Logs and Athena | Network visibility and log analysis |
| EventBridge and Lambda | Security automation and event-driven response |
| Zero Trust | Identity, network and resource-level access |

## Standard lab workflow

```mermaid
flowchart LR
    A[Provision] --> B[Configure]
    B --> C[Generate test events]
    C --> D[Validate controls]
    D --> E[Record sanitized evidence]
    E --> F[Destroy resources]
```

Use the [lab documentation template](../guides/lab-template.md) for each new lab.
