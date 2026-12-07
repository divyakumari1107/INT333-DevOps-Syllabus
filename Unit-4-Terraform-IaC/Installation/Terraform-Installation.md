# Terraform Installation and Setup

## 1. Prerequisites
- 64-bit Linux, macOS, or Windows machine
- Git installed
- *(For Cloud labs)* AWS CLI (`aws configure`), Azure CLI (`az login`), or Google Cloud SDK (`gcloud auth application-default login`)

---

## 2. Installing on Ubuntu / Debian (Official HashiCorp APT Repo)

```bash
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common curl

# Add HashiCorp GPG key
wget -O- https://apt.releases.hashicorp.com/gpg | \
  gpg --dearmor | \
  sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

# Add official repository
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
  https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt-get update && sudo apt-get install -y terraform
```

---

## 3. Installing on Windows (Winget / Chocolatey)

```powershell
# Using winget
winget install Hashicorp.Terraform

# Or using Chocolatey
choco install terraform
```

---

## 4. Installing on macOS (Homebrew)

```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

---

## 5. Verify Installation & Create a Project Directory

```bash
terraform -version
terraform -help

# Recommended project layout
mkdir -p my-terraform-lab && cd my-terraform-lab
touch main.tf variables.tf outputs.tf providers.tf
```

Ensure `.gitignore` excludes `.terraform/`, `*.tfstate`, `*.tfstate.*`, and `*.tfvars` so sensitive state and credentials are never pushed to Git.
