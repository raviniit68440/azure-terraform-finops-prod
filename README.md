# Azure Enterprise FinOps Landing Zone

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.9.0-623CE4?logo=terraform)
![Azure](https://img.shields.io/badge/Cloud-Microsoft%20Azure-0078D4?logo=microsoftazure)
![Security](https://img.shields.io/badge/Security-SAST%20%7C%20SCA%20%7C%20DAST-success)

Enterprise-grade Azure FinOps platform implementing Cloud Adoption Framework (CAF) naming, automated Cost Management Budgets, Storage Lifecycle Tiering, and a hardened FinOps Telemetry API.

## Architecture

```mermaid
flowchart LR
    GHA[GitHub Actions / ADO] -->|OIDC| TF[Terraform]
    TF --> RG[rg-finops-prod-eus2-001]
    RG --> ST[stfinopsexpprod001<br/>Cool/Archive Lifecycle]
    RG --> BUD[Consumption Budget<br/>80% Actual / 100% Forecast]
    GHA -->|SAST/SCA/DAST| APP[FinOps Telemetry API]
```

## Zero-Trust & Compliance Baseline

| Control | Standard | Implementation |
|---|---|---|
| Storage TLS | CIS Azure 3.1 | `min_tls_version = "TLS1_2"` |
| Public Blob Access | CIS Azure 3.7 | `allow_nested_items_to_be_public = false` |
| Cost Governance | FinOps Foundation | Monthly budgets + 30/90/365d lifecycle tiering |

## Repository Structure

```text
├── .github/workflows/
│   ├── infra-cicd.yml          # Terraform fmt/validate, tfsec, checkov, OIDC plan/apply
│   └── app-cicd.yml            # pytest, bandit, semgrep, pip-audit, trivy, deploy, OWASP ZAP
├── pipelines/
│   ├── azure-pipelines-infra.yml
│   └── azure-pipelines-app.yml
├── infra/
│   ├── environments/
│   │   ├── dev/
│   │   └── prod/
│   └── modules/
└── app/                        # Hardened non-root FastAPI microservice + Dockerfile + tests
```
