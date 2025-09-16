# 🚀 AWS S3 Static Website Hosting with Terraform

This project provisions an **Amazon S3 bucket** to host a static website using **Terraform**.  
It automates the creation of the bucket, policies, ownership controls, public access rules, and uploads your `index.html`, `error.html`, and `profile.png`.

<img width="1200" height="675" alt="kb-ima--34-" src="https://github.com/user-attachments/assets/0d7d718b-839c-452c-b4f0-aadc834efd8a" />

---
## 📂 Project Structure
```
├── main.tf # Main Terraform configuration
├── provider.tf # AWS provider configuration
├── variable.tf # Variables (bucket name, etc.)
├── index.html # Static website homepage
├── error.html # Error page
└── profile.png # Profile image for the portfolio site
```

---

## ⚙️ Features

- ✅ Creates an **S3 bucket** for static website hosting  
- ✅ Configures **ownership & ACLs** (`BucketOwnerPreferred`, `public-read`)  
- ✅ Sets **bucket policies** for public read access  
- ✅ Enables **S3 static website hosting** (index & error documents)  
- ✅ Automatically uploads `index.html`, `error.html`, and `profile.png`  

---

## 🛠️ Prerequisites

Make sure you have installed:

- [Terraform](https://developer.hashicorp.com/terraform/downloads) (v1.5+ recommended)  
- An AWS account with appropriate permissions (S3 + IAM)  

## 🚀 Usage

### 1- Clone this repository

git clone https://github.com/Hesham-Elngar/terraform-s3-portfolio-project.git

```bash
cd terraform-s3-portfolio-project
```

### 2- Initialize Terraform

```bash
terraform init
```

### 3- Preview the infrastructure plan

```bash
terraform plan
```

### 4- Apply the configuration

```bash
terraform apply -auto-approve
```

### 5- Get your website URL

After deployment, your static site will be available at:
```bash
http://myhs3bucketname.s3-website-eu-west-1.amazonaws.com/
```

### 6- Destroying Resources
To tear down all created resources:
```bash
terraform destroy  -auto-approve
```


---

## 📸 Screenshots
<img width="1916" height="880" alt="Screenshot 2025-09-16 112803" src="https://github.com/user-attachments/assets/e09923df-276e-4cbd-8e6c-850cb98a99c0" />

<img width="1906" height="770" alt="Screenshot 2025-09-16 112834" src="https://github.com/user-attachments/assets/8d47daf6-f476-47ca-8a5c-4b4b8858b427" />

<img width="1906" height="846" alt="Screenshot 2025-09-16 112855" src="https://github.com/user-attachments/assets/ee36e862-fea4-45b3-9688-4f4ed47eff19" />


<img width="1881" height="786" alt="Screenshot 2025-09-16 112914" src="https://github.com/user-attachments/assets/f0a11847-af63-4613-9816-559df677841e" />


---

## 🐛 Troubleshooting

### Common Issues
#### 1- Bucket name already exists
S3 bucket names are globally unique, choose a different name
#### 2- Access denied errors
Verify AWS credentials have appropriate S3 permissions
#### 3- Website not loading properly
Check that index.html and error.html are in the root of your Terraform directory

---

## 🤝 Contributing

1- Fork the repository \
2- Create a feature branch \
3- Commit your changes \
4- Push to the branch \
5- Create a Pull Request
