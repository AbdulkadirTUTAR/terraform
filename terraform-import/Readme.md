# Hands-on Terraform-04: Terraform Import

**Topics:** Terraform Import, AWS EC2, Import Blocks, Terraform State Management, Configuration Generation

## Overview

This hands-on project focuses on importing existing AWS infrastructure into Terraform management.

The main objective is to understand how to bring manually created AWS resources under Terraform control using different import methods and manage them through Terraform State.

## Learning Outcomes

At the end of this hands-on training, I learned how to:

- Import existing AWS resources into Terraform.
- Use the classic Terraform CLI import command.
- Use declarative Terraform Import Blocks.
- Generate Terraform configuration for existing resources.
- Inspect and manage Terraform State.
- Remove resources from Terraform State without deleting them from AWS.
- Understand the relationship between Terraform configuration and infrastructure state.

---

# Part 1 - Understanding Terraform Import

## 1. What is Terraform Import?

Terraform Import allows existing infrastructure resources to be brought under Terraform management.

For example, an EC2 instance created manually through the AWS Management Console can be imported into Terraform State.

Importing a resource does not create a new AWS resource. Instead, it associates an existing resource with a Terraform resource address in the state.

## 2. Import Workflow

Bringing existing infrastructure under Terraform management involves five main steps:

1. Identify the existing AWS resource.
2. Write a Terraform configuration that matches the resource.
3. Import the resource into Terraform State.
4. Review the Terraform plan.
5. Apply the configuration if necessary.

---

# Part 2 - Terraform Import Methods

## Method 1 - Classic CLI Import

The classic CLI import method imports an existing AWS resource into Terraform State using a terminal command.

### Example: Importing an Existing EC2 Instance

First, identify the existing EC2 instance from the AWS Management Console.

Create a Terraform configuration matching the existing instance.

Example:

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "tf-instances" {
  ami           = "ami-xxxxxxxxxxxxxxxxx"
  instance_type = "t3.micro"

  key_name = "your-key-pair"

  tags = {
    Name = "ubuntu-24.04"
  }
}
```

Initialize Terraform:

```bash
terraform init
```

Import the existing EC2 instance:

```bash
terraform import aws_instance.tf-instances i-xxxxxxxxxxxxxxxxx
```

Review the current configuration:

```bash
terraform plan
```

Apply any required configuration changes:

```bash
terraform apply
```

### Important Notes

- CLI Import is a one-time operation.
- It updates the Terraform State.
- The resource configuration must be written manually.
- Terraform State and configuration should be reviewed after importing.
- Differences between the actual infrastructure and configuration should be evaluated using `terraform plan`.

---

## Method 2 - Terraform Import Block

Terraform 1.5 and later support declarative import blocks.

Unlike classic CLI Import, the import operation is defined directly in Terraform configuration files.

### Example: Importing an Existing EC2 Instance

```hcl
import {
  to = aws_instance.example
  id = "i-xxxxxxxxxxxxxxxxx"
}

resource "aws_instance" "example" {
  ami           = "ami-xxxxxxxxxxxxxxxxx"
  instance_type = "t3.micro"
}
```

Initialize Terraform:

```bash
terraform init
```

Review the import operation:

```bash
terraform plan
```

Execute the import:

```bash
terraform apply
```

Check the imported resource:

```bash
terraform state list
```

### Important Notes

- Import operations are declared in Terraform configuration.
- Terraform performs the import during `terraform apply`.
- Import blocks can be kept as documentation or removed after a successful import.
- The resource configuration must still be reviewed and maintained.

---

## Method 3 - Generate Configuration

Terraform provides the `-generate-config-out` option to generate configuration for existing infrastructure.

This method is useful when importing resources whose complete configuration is not already known.

### Example: Importing an Existing Security Group

First, create a Security Group in AWS.

Define an import block:

```hcl
import {
  to = aws_security_group.mysg
  id = "sg-xxxxxxxxxxxxxxxxx"
}
```

Generate the Terraform configuration:

```bash
terraform plan -generate-config-out=terraform-sg.tf
```

Review the generated configuration file:

```bash
cat terraform-sg.tf
```

After reviewing and adjusting the generated configuration, run:

```bash
terraform plan
terraform apply
```

Verify the imported resource:

```bash
terraform state list
```

### Important Notes

- Terraform generates configuration based on the existing resource.
- Generated configuration should be reviewed before applying.
- Some generated arguments may need adjustment.
- The `-generate-config-out` feature is experimental and may change in future Terraform releases.

---

# Part 3 - Terraform State Management

## 1. What is Terraform State?

Terraform State stores information about infrastructure resources managed by Terraform.

It helps Terraform understand the relationship between resource definitions and actual infrastructure.

List resources tracked in the current state:

```bash
terraform state list
```

Inspect a specific resource:

```bash
terraform state show aws_instance.example
```

## 2. Removing Resources from Terraform State

Sometimes an existing AWS resource should no longer be managed by Terraform.

In this case, `terraform state rm` can be used.

Example:

```bash
terraform state rm aws_security_group.ogi-sec-grp
```

### What Does This Command Do?

- Removes the resource from Terraform State.
- Stops Terraform from managing that resource.
- Does not delete the actual AWS resource.
- Leaves the resource running in AWS.

### When Should It Be Used?

- When Terraform management needs to be detached from a resource.
- When a resource is attached to other AWS services.
- When deleting the resource could cause unwanted infrastructure changes.

**Important:** Do not delete the entire `terraform.tfstate` file to remove a single resource. This may cause Terraform to lose track of other managed infrastructure.

---

# Part 4 - Important Commands

| Command | Description |
|---|---|
| `terraform init` | Initializes the Terraform working directory. |
| `terraform plan` | Previews infrastructure changes. |
| `terraform apply` | Applies configuration and import operations. |
| `terraform import` | Imports an existing resource into state. |
| `terraform state list` | Lists resources tracked in state. |
| `terraform state show` | Displays details of a state resource. |
| `terraform state rm` | Removes a resource from Terraform State. |
| `terraform destroy` | Destroys resources managed by the current configuration. |

**Warning:** `terraform destroy` can permanently delete imported AWS resources. Use it only when deletion is intended and safe.

---

# Part 5 - Key Takeaways

Through this hands-on training, I practiced:

- Bringing existing AWS infrastructure under Terraform management.
- Importing EC2 instances and Security Groups.
- Using classic CLI Import.
- Using declarative Import Blocks.
- Generating Terraform configuration for existing resources.
- Understanding Terraform State.
- Managing resource ownership without deleting AWS infrastructure.

## Technologies Used

- Terraform
- AWS
- AWS EC2
- AWS Security Groups
- HCL
- Terraform Import
- Terraform State Management

---

# Türkçe Dokümantasyon

# Uygulamalı Terraform-04: Terraform Import

## Genel Bakış

Bu uygulamalı çalışmada AWS üzerinde önceden oluşturulmuş kaynakları Terraform yönetimine dahil etmeyi öğrendim.

Temel amaç, manuel olarak oluşturulan AWS kaynaklarını farklı import yöntemleri kullanarak Terraform State içerisine aktarmak ve bu kaynakları Terraform üzerinden yönetmektir.

## Öğrenme Kazanımları

Bu çalışma sonunda:

- Mevcut AWS kaynaklarını Terraform'a import etmeyi,
- Klasik Terraform CLI Import yöntemini kullanmayı,
- Terraform Import Block yapısını kullanmayı,
- Mevcut kaynaklardan Terraform konfigürasyonu oluşturmayı,
- Terraform State dosyasını incelemeyi ve yönetmeyi,
- Kaynakları AWS üzerinden silmeden Terraform yönetiminden çıkarmayı öğrendim.

---

# Bölüm 1 - Terraform Import Nedir?

Terraform Import, AWS üzerinde önceden oluşturulmuş kaynakların Terraform yönetimine dahil edilmesini sağlar.

Örneğin AWS Management Console üzerinden manuel olarak oluşturulan bir EC2 instance, Terraform State içerisine aktarılabilir.

Import işlemi yeni bir AWS kaynağı oluşturmaz. Mevcut kaynağı Terraform içerisindeki bir resource adresiyle ilişkilendirir.

## Import İşlem Aşamaları

Mevcut bir altyapıyı Terraform yönetimine almak için beş temel adım izlenir:

1. Import edilecek AWS kaynağını belirlemek.
2. Kaynağa uygun Terraform konfigürasyonunu yazmak.
3. Kaynağı Terraform State içerisine aktarmak.
4. Terraform Plan çıktısını incelemek.
5. Gerekli düzenlemelerden sonra Apply işlemini gerçekleştirmek.

---

# Bölüm 2 - Terraform Import Yöntemleri

## Yöntem 1 - Classic CLI Import

Klasik CLI Import yöntemi, mevcut AWS kaynaklarını terminal üzerinden Terraform State içerisine aktarmayı sağlar.

### Örnek: Mevcut EC2 Instance Import İşlemi

Öncelikle AWS Management Console üzerinden mevcut EC2 instance belirlenir.

Bu instance ile eşleşen Terraform konfigürasyonu hazırlanır.

```hcl
resource "aws_instance" "tf-instances" {
  ami           = "ami-xxxxxxxxxxxxxxxxx"
  instance_type = "t3.micro"

  key_name = "your-key-pair"

  tags = {
    Name = "ubuntu-24.04"
  }
}
```

Terraform başlatılır:

```bash
terraform init
```

EC2 instance import edilir:

```bash
terraform import aws_instance.tf-instances i-xxxxxxxxxxxxxxxxx
```

Konfigürasyon kontrol edilir:

```bash
terraform plan
```

Gerekli değişiklikler uygulanır:

```bash
terraform apply
```

### Önemli Noktalar

- CLI Import tek seferlik bir işlemdir.
- Terraform State dosyasını günceller.
- Kaynağın Terraform konfigürasyonu manuel hazırlanmalıdır.
- Import sonrasında State ve konfigürasyon kontrol edilmelidir.
- Gerçek altyapı ile konfigürasyon arasındaki farklılıklar `terraform plan` üzerinden değerlendirilmelidir.

## Yöntem 2 - Terraform Import Block

Terraform 1.5 ve üzeri sürümlerde deklaratif Import Block yapısı kullanılabilir.

Bu yöntemde import işlemi doğrudan Terraform konfigürasyon dosyasında tanımlanır.

### Örnek

```hcl
import {
  to = aws_instance.example
  id = "i-xxxxxxxxxxxxxxxxx"
}

resource "aws_instance" "example" {
  ami           = "ami-xxxxxxxxxxxxxxxxx"
  instance_type = "t3.micro"
}
```

Terraform başlatılır:

```bash
terraform init
```

Import işlemi planlanır:

```bash
terraform plan
```

İşlem gerçekleştirilir:

```bash
terraform apply
```

Import edilen kaynak kontrol edilir:

```bash
terraform state list
```

### Önemli Noktalar

- Import işlemi Terraform konfigürasyonu içerisinde tanımlanır.
- Import işlemi `terraform apply` sırasında gerçekleştirilir.
- Import Block işlemi tamamlandıktan sonra kaldırılabilir veya kayıt amacıyla bırakılabilir.
- Kaynağın Terraform konfigürasyonu kontrol edilmelidir.

## Yöntem 3 - Generate Configuration

Terraform, mevcut kaynaklar için otomatik konfigürasyon oluşturmak amacıyla `-generate-config-out` seçeneğini sunar.

Bu yöntem, mevcut kaynağın tüm konfigürasyon ayrıntılarının bilinmediği durumlarda kullanışlıdır.

### Örnek: Security Group Import

Öncelikle AWS üzerinde bir Security Group oluşturulur.

Import Block tanımlanır:

```hcl
import {
  to = aws_security_group.mysg
  id = "sg-xxxxxxxxxxxxxxxxx"
}
```

Terraform konfigürasyonu oluşturulur:

```bash
terraform plan -generate-config-out=terraform-sg.tf
```

Oluşturulan dosya incelenir:

```bash
cat terraform-sg.tf
```

Gerekli düzenlemeler yapıldıktan sonra:

```bash
terraform plan
terraform apply
```

Kaynak kontrol edilir:

```bash
terraform state list
```

### Önemli Noktalar

- Terraform mevcut kaynak üzerinden konfigürasyon oluşturur.
- Oluşturulan dosya Apply işleminden önce incelenmelidir.
- Bazı parametrelerde düzenleme yapılması gerekebilir.
- `-generate-config-out` özelliği deneysel niteliktedir ve gelecekte değişebilir.

---

# Bölüm 3 - Terraform State Yönetimi

## 1. Terraform State Nedir?

Terraform State, Terraform tarafından yönetilen altyapı kaynaklarının bilgilerini saklar.

Terraform'un kaynak tanımları ile AWS üzerindeki gerçek altyapı arasındaki ilişkiyi takip etmesini sağlar.

State içerisindeki kaynakları listelemek için:

```bash
terraform state list
```

Belirli bir kaynağın ayrıntılarını incelemek için:

```bash
terraform state show aws_instance.example
```

## 2. Kaynakları Terraform State İçerisinden Çıkarma

Bazı durumlarda AWS kaynağının Terraform tarafından yönetilmesi istenmeyebilir.

Bu durumda `terraform state rm` komutu kullanılır.

Örnek:

```bash
terraform state rm aws_security_group.ogi-sec-grp
```

### Bu Komut Ne Yapar?

- Kaynağı Terraform State içerisinden çıkarır.
- Terraform'un kaynak üzerindeki yönetimini sonlandırır.
- AWS üzerindeki gerçek kaynağı silmez.
- Kaynak AWS üzerinde çalışmaya devam eder.

### Hangi Durumlarda Kullanılır?

- Bir kaynağın Terraform yönetiminden çıkarılması gerektiğinde.
- Kaynak başka AWS servislerine bağlı olduğunda.
- Kaynağın silinmesi istenmeyen altyapı değişikliklerine neden olabileceğinde.

**Önemli:** Tek bir kaynağı çıkarmak için tüm `terraform.tfstate` dosyasını silmemek gerekir. Bu işlem diğer kaynakların takibinin kaybolmasına neden olabilir.

---

# Bölüm 4 - Önemli Terraform Komutları

| Komut | Açıklama |
|---|---|
| `terraform init` | Terraform çalışma dizinini başlatır. |
| `terraform plan` | Altyapıda yapılacak değişiklikleri gösterir. |
| `terraform apply` | Konfigürasyonu ve import işlemlerini uygular. |
| `terraform import` | Mevcut kaynağı State içerisine aktarır. |
| `terraform state list` | State içerisindeki kaynakları listeler. |
| `terraform state show` | Bir kaynağın State ayrıntılarını gösterir. |
| `terraform state rm` | Kaynağı State içerisinden çıkarır. |
| `terraform destroy` | Mevcut konfigürasyonun yönettiği kaynakları siler. |

**Uyarı:** `terraform destroy`, import edilmiş AWS kaynaklarını da silebilir. Yalnızca silme işlemi gerçekten isteniyorsa kullanılmalıdır.

---

# Bölüm 5 - Sonuç

Bu uygulamalı çalışma sayesinde mevcut AWS altyapısının Terraform yönetimine dahil edilmesini, farklı import yöntemlerini ve Terraform State yönetimini öğrendim.

Özellikle CLI Import, Import Block ve Generate Configuration yöntemlerini karşılaştırarak mevcut kaynakların Terraform üzerinden nasıl yönetilebileceğini deneyimledim.

## Kullanılan Teknolojiler

- Terraform
- AWS
- AWS EC2
- AWS Security Groups
- HCL
- Terraform Import
- Terraform State Management
