# Azure AKS Terraform Project (Custom Modules)

Modular Terraform project provisioning two isolated Azure environments (**dev** and **staging**) in **Central India (`centralindia`)** using shared custom modules.

## Project Structure

```text
tf_project_devops/
├── .github/
│   └── workflows/
│       └── terraform-ci.yml        # Runs fmt & validate on push/PR
├── .gitattributes                  # Consistent LF line endings
├── .gitignore                      # Excludes state, plans, caches, and real *.tfvars
├── modules/
│   ├── resource_group/             # Azure Resource Group
│   ├── service_principal/          # Entra ID App, SPN, rotating secret & subscription Contributor role
│   ├── key_vault/                  # Azure Key Vault, deployer access policy & SPN credential secrets
│   └── aks/                        # AKS cluster (default system pool) + additional user node pool
└── environments/
    ├── dev/
    │   └── terraform.tfvars.example
    └── staging/
        └── terraform.tfvars.example
```

## What Each Environment Creates

| Resource | Dev | Staging |
| --- | --- | --- |
| Resource Group (`centralindia`) | `demo-devops435-dev-rg` | `demo-devops435-staging-rg` |
| Service Principal (`Contributor` at subscription scope) | `spn-devops435-dev` | `spn-devops435-staging` |
| Key Vault (stores SPN secrets) | `kv-devops435-dev-ci` | `kv-devops435-stg-ci` |
| AKS Cluster | `aks-devops435-dev` | `aks-devops435-staging` |
| Node Pools | `system` (1–2) + `userpool` (1–3) | `system` (2–3) + `userpool` (2–4) |

Secrets stored in each environment's Key Vault:
- `spn-client-id`
- `spn-client-secret`
- `spn-tenant-id`
- `spn-subscription-id`

## Prerequisites

1. [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) logged in (`az login`).
2. [Terraform](https://developer.hashicorp.com/terraform/install) `>= 1.5`.
3. Permissions on your deploying identity:
   - Ability to create Entra ID applications and service principals (e.g., Application Developer or Global Admin).
   - `Owner` or `User Access Administrator` + `Contributor` on the target Azure subscription (required to assign the subscription-level `Contributor` role).
4. Set your target subscription ID via environment variable or inside your local `terraform.tfvars`:
   ```powershell
   $env:ARM_SUBSCRIPTION_ID = "<your-subscription-id>"
   ```
5. Update `key_vault_name` in your local `terraform.tfvars` if `kv-devops435-dev-ci` / `kv-devops435-stg-ci` is already taken globally.

## Usage

> Real `*.tfvars` files are ignored by `.gitignore` so subscription IDs and local values are not committed. Copy the example file first if you don't already have a local `terraform.tfvars`.

### Deploy Dev
```powershell
cd environments/dev
Copy-Item terraform.tfvars.example terraform.tfvars   # if needed
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

### Deploy Staging
```powershell
cd environments/staging
Copy-Item terraform.tfvars.example terraform.tfvars   # if needed
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

### Push to GitHub
```powershell
git init
git status
git add .
git commit -m "Initial Terraform custom modules for dev and staging"
git branch -M main
git remote add origin https://github.com/<your-username>/<repo-name>.git
git push -u origin main
```

Or use VS Code's **Source Control** view (`Ctrl+Shift+G`) → **Publish to GitHub**.

### CI Validation
GitHub Actions ([terraform-ci.yml](.github/workflows/terraform-ci.yml)) automatically runs `terraform fmt -check -recursive`, `terraform init -backend=false`, and `terraform validate` for both `dev` and `staging` on pushes and pull requests to `main`.

### Optional: Remote State Backend
Each environment's `providers.tf` contains a commented `backend "azurerm"` block that can be uncommented to store Terraform state in Azure Blob Storage.

> **Security Note:** The Service Principal client secret is stored in both Azure Key Vault and Terraform state (`terraform.tfstate`). Never commit state or plan files. For production or shared team usage, configure an encrypted remote backend with restricted access.
