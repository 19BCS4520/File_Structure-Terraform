# 🛡️ Terraform Strict-Type Infrastructure Demo

![Terraform](https://img.shields.io/badge/Terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Status](https://img.shields.io/badge/Status-Educational-green?style=for-the-badge)

> **"Fail Fast, Fail Cheap."** — This project demonstrates how to move beyond basic Terraform scripts to build enterprise-grade, self-validating infrastructure using strict types.

---

## 🧐 About The Project

In the world of Infrastructure as Code, using generic `string` or `list` variables often leads to silent misconfigurations. This repository is a proof-of-concept for **Resilient Terraform**, focusing on:

* **Type Safety**: Enforcing specific data structures (`object`, `tuple`, `set`).
* **Automated Hygiene**: Using `set` to automatically remove duplicates.
* **Business Logic**: Embedding custom validation rules directly into variables.

## 🚀 Key Features

### 1. Automatic Deduplication with `set(string)`
No more duplicate IAM users or Security Group rules.
```hcl
variable "admin_user_ids" {
  type    = set(string)
  # Input:  ["alice", "bob", "alice"]
  # Output: ["alice", "bob"]
}
