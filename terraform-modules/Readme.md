# Hands-on Terraform-04: Terraform Modules

**Topics:** Terraform Modules, Input Variables, Module Outputs, DEV & PROD Environments

## Overview

This hands-on project focuses on creating reusable Terraform modules and calling them from different environments.

The main objective is to build a reusable AWS VPC module and use the same module in both DEV and PROD environments.

## Learning Outcomes

At the end of this hands-on training, I learned how to:

- Create reusable Terraform modules.
- Define input variables.
- Pass variables to child modules.
- Export resource attributes using module outputs.
- Call the same module from different environments.
- Organize Terraform projects using a modular directory structure.

## 1. What is a Terraform Module?

A Terraform module is a container for multiple resources that are used together.

Modules help organize infrastructure code, reduce duplication, and make configurations reusable.

Terraform uses the `.tf` files in the working directory as the root module. A root module can call other modules and exchange values through input variables and outputs.

## 2. Project Structure

```text
terraform-modules/
│
├── dev/
│   └── dev-vpc.tf
│
├── modules/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
└── prod/
    └── prod-vpc.tf
```

- `modules/`: Contains reusable VPC infrastructure definitions.
- `dev/`: Calls the VPC module for the development environment.
- `prod/`: Calls the same VPC module for the production environment.

## 3. Creating the VPC Module

The module contains the following AWS resources:

- AWS VPC
- Public Subnet
- Private Subnet

### Input Variables

The `variables.tf` file defines:

- `environment`
- `vpc_cidr_block`
- `public_subnet_cidr`
- `private_subnet_cidr`

Default CIDR configurations:

| Resource | CIDR |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |

### Module Outputs

The `outputs.tf` file exports the following resource attributes:

- `vpc_id`
- `vpc_cidr`
- `public_subnet_cidr`
- `private_subnet_cidr`

These outputs allow the root module to access information from the child module.

## 4. Calling the Module

The same VPC module is called from two different environments.

**DEV Environment**

```hcl
module "tf-vpc" {
  source      = "../modules"
  environment = "DEV"
}

output "vpc-cidr-block" {
  value = module.tf-vpc.vpc_cidr
}
```

**PROD Environment**

```hcl
module "tf-vpc" {
  source      = "../modules"
  environment = "PROD"
}

output "vpc-cidr-block" {
  value = module.tf-vpc.vpc_cidr
}
```

The same infrastructure code can be reused in both environments by passing different input values.

## 5. Initializing and Deploying

Run the following commands separately in the DEV and PROD directories:

```bash
terraform init
terraform plan
terraform apply
```

After deployment, verify the VPC and subnet resources in the AWS Management Console.

### Destroying Infrastructure

To remove the resources created during this lab:

```bash
terraform destroy
```

**Note:** This command permanently deletes the resources managed by the current Terraform configuration. Use it carefully.

## 6. Key Takeaways

Through this hands-on training, I practiced:

- Building reusable Terraform modules.
- Separating infrastructure into DEV and PROD environments.
- Passing input variables between root and child modules.
- Exporting resource attributes through outputs.
- Reusing the same infrastructure code across multiple environments.
- Organizing Terraform projects with a modular directory structure.

## Technologies Used

- Terraform
- AWS
- AWS VPC
- AWS Subnets
- HCL
- Terraform Modules

---

# Türkçe Dokümantasyon

# Uygulamalı Terraform-04: Terraform Modülleri

## Genel Bakış

Bu uygulamalı çalışmada Terraform'un modül yapısı üzerinde çalıştım.

Temel amaç, tekrar kullanılabilir bir AWS VPC modülü oluşturmak ve aynı modülü DEV ve PROD ortamlarında kullanmaktır.

## Öğrenme Kazanımları

Bu çalışma sonunda:

- Tekrar kullanılabilir Terraform modülleri oluşturmayı,
- Input variable tanımlamayı,
- Child module içerisine değişken göndermeyi,
- Output kullanarak kaynak bilgilerini dışarı aktarmayı,
- Aynı modülü farklı ortamlarda çağırmayı,
- Terraform projelerini modüler klasör yapısıyla organize etmeyi öğrendim.

## 1. Terraform Modülü Nedir?

Terraform modülü, birlikte kullanılan birden fazla kaynağı bir araya getiren yapılandırma grubudur.

Modüller sayesinde altyapı kodları daha düzenli, tekrar kullanılabilir ve yönetilebilir hale gelir.

Terraform, komutların çalıştırıldığı dizindeki `.tf` dosyalarını root module olarak değerlendirir. Root module, başka modülleri çağırabilir ve bu modüllerle input ve output değerleri üzerinden iletişim kurabilir.

## 2. Proje Klasör Yapısı

```text
terraform-modules/
│
├── dev/
│   └── dev-vpc.tf
│
├── modules/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
└── prod/
    └── prod-vpc.tf
```

- `modules/`: Tekrar kullanılabilir VPC altyapısının tanımlandığı klasör.
- `dev/`: VPC modülünün geliştirme ortamında çağrıldığı klasör.
- `prod/`: Aynı VPC modülünün production ortamında çağrıldığı klasör.

## 3. VPC Modülünün Oluşturulması

Modül içerisinde aşağıdaki AWS kaynakları tanımlandı:

- AWS VPC
- Public Subnet
- Private Subnet

### Input Variables

`variables.tf` içerisinde şu değişkenler tanımlandı:

- `environment`
- `vpc_cidr_block`
- `public_subnet_cidr`
- `private_subnet_cidr`

Varsayılan CIDR değerleri:

| Kaynak | CIDR |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |

### Module Outputs

`outputs.tf` dosyasında aşağıdaki bilgiler dışarıya açıldı:

- `vpc_id`
- `vpc_cidr`
- `public_subnet_cidr`
- `private_subnet_cidr`

Bu sayede root module içerisinden child module tarafından oluşturulan kaynakların bilgilerine erişilebildi.

## 4. Modülün Çağrılması

Oluşturulan aynı VPC modülü iki farklı ortamda çağrıldı.

**DEV ortamı:**

```hcl
module "tf-vpc" {
  source      = "../modules"
  environment = "DEV"
}

output "vpc-cidr-block" {
  value = module.tf-vpc.vpc_cidr
}
```

**PROD ortamı:**

```hcl
module "tf-vpc" {
  source      = "../modules"
  environment = "PROD"
}

output "vpc-cidr-block" {
  value = module.tf-vpc.vpc_cidr
}
```

Böylece aynı altyapı kodunu tekrar yazmadan farklı ortamlarda kullanmak mümkün oldu.

## 5. Terraform Başlatma ve Uygulama

DEV ve PROD klasörlerinde ayrı ayrı aşağıdaki komutlar çalıştırıldı:

```bash
terraform init
terraform plan
terraform apply
```

Daha sonra AWS Management Console üzerinden oluşturulan VPC ve subnet kaynakları kontrol edildi.

### Altyapıyı Silme

Laboratuvar çalışmasında oluşturulan kaynakları kaldırmak için:

```bash
terraform destroy
```

**Not:** Bu komut mevcut Terraform yapılandırması tarafından yönetilen kaynakları AWS üzerinden siler. Dikkatli kullanılmalıdır.

## 6. Sonuç

Bu uygulamalı çalışma sayesinde Terraform modül yapısını, input ve output değişkenlerini ve farklı ortamlar arasında modül kullanımını öğrendim.

Aynı altyapı kodunun DEV ve PROD ortamlarında tekrar kullanılabileceğini uygulamalı olarak deneyimledim.

## Kullanılan Teknolojiler

- Terraform
- AWS
- AWS VPC
- AWS Subnets
- HCL
- Terraform Modules
