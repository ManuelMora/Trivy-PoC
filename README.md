# 🚀 Secure Landing Zone

[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Security Scan IaC](https://github.com/username/Secure-Landing-Zone/actions/workflows/security-scan.yml/badge.svg)](https://github.com/username/Secure-Landing-Zone/actions/workflows/security-scan.yml)

This repository serves as a Proof of Concept (PoC) demonstrating how to use [Trivy](https://trivy.dev/) to scan Terraform Infrastructure as Code (IaC) for security vulnerabilities within a CI/CD pipeline.

## 🎯 How It Works

* **Vulnerable Infrastructure:** The `main.tf` file contains an AWS S3 bucket with an intentional misconfiguration (public access allowed).
* **Automated Scanning:** The GitHub Actions workflow (`.github/workflows/security-scan.yml`) runs on every push and pull request.
* **Expected Result:** The CI/CD pipeline is designed to **fail** during the static scan step, correctly identifying the security issue and preventing the insecure infrastructure from proceeding.

## 🛠️ Running Locally

To test the vulnerability scanner locally on your own machine, install the Trivy CLI and run:

```bash
# Scan the current directory for IaC misconfigurations
trivy config .
```

## 📝 License

Copyright © 2026 [Manuel Mora](https://github.com/ManuelMora).  
This project is licensed under the [Apache License 2.0](https://opensource.org/licenses/Apache-2.0).