# AWS S3 Static Website with Terraform

This project provisions an AWS S3 bucket configured for static website hosting using Terraform. It uploads your portfolio files (`index.html`, `error.html`, `profile.png`) and sets up public access for website hosting.

## Features

- Creates an S3 bucket with public-read ACL
- Configures bucket for static website hosting
  - `index.html` as the main page
  - `error.html` as the error page
- Uploads static assets (`index.html`, `error.html`, `profile.png`)
- Sets ownership controls and public access block

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.12.2
- AWS account and credentials configured

## Usage

1. **Clone the repository**  
   ```
   git clone <your-repo-url>
   cd project1
   ```

2. **Initialize Terraform**  
   ```
   terraform init
   ```

3. **Set bucket name**  
   Edit `terraform.tfvars` or set `bucket_name` variable as needed.

4. **Apply the configuration**  
   ```
   terraform apply
   ```

5. **Access your website**  
   After apply, find the website endpoint in the AWS S3 bucket properties.

## Files

- `main.tf` – Main Terraform resources
- `variable.tf` – Input variables
- `provider.tf` – AWS provider configuration
- `output.tf` – Outputs
- `index.html` – Portfolio homepage
- `error.html` – Custom error page
- `profile.png` – Profile image

## License

See [LICENSE.txt](.terraform/providers/registry.terraform.io/hashicorp/aws/6.9.0/darwin_arm64/LICENSE.txt) for details.

---
