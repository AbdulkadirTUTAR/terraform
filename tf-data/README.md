# Hands-on Terraform-03: AWS Data Sources and EC2

## Project Overview

The purpose of this project is to understand how Terraform Data Sources work with AWS.

Using the `aws_ami` data source, Terraform searches for the most recent AMI owned by my AWS account that matches the `my_tf*` name pattern.

The AMI ID returned by the data source is then used to create a new EC2 instance.

## Configuration Details

- **Cloud Provider:** AWS
- **Region:** `eu-north-1`
- **Terraform Provider:** AWS `~> 6.0`
- **Data Source:** `aws_ami`
- **AMI Owner:** Self
- **AMI Name Pattern:** `my_tf*`
- **Instance Type:** `t3.micro`
- **Key Pair:** `Abdulkadiraws`
- **EC2 Name Tag:** `tf-02-tf-session-3`

## Terraform Workflow

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

To remove the created infrastructure:

```bash
terraform destroy
```

## Learning Outcomes

- Understanding Terraform Data Sources.
- Retrieving existing AWS resources dynamically.
- Finding an AMI using filters.
- Using a Data Source output as an EC2 resource input.
- Creating an EC2 instance with a dynamically retrieved AMI.

---

# Türkçe Açıklama

## Proje Hakkında

Bu projenin amacı, Terraform Data Source yapısının AWS üzerinde nasıl kullanıldığını öğrenmektir.

`aws_ami` data bloğu kullanılarak AWS hesabıma ait, adı `my_tf*` kalıbına uyan en güncel AMI bulunur.

Data Source tarafından döndürülen AMI ID değeri kullanılarak yeni bir EC2 instance oluşturulur.

## Yapılandırma Bilgileri

- **Bulut Sağlayıcısı:** AWS
- **Bölge:** `eu-north-1`
- **Data Source:** `aws_ami`
- **AMI Sahibi:** Kendi AWS hesabım
- **AMI İsim Kalıbı:** `my_tf*`
- **Instance Tipi:** `t3.micro`
- **Key Pair:** `Abdulkadiraws`
- **EC2 Etiketi:** `tf-02-tf-session-3`

## Öğrenme Kazanımları

- Terraform Data Source mantığını öğrenmek.
- AWS üzerindeki mevcut kaynakları dinamik olarak sorgulamak.
- Filtre kullanarak AMI bulmak.
- Data Source çıktısını EC2 kaynağında kullanmak.
- Bulunan AMI üzerinden yeni bir EC2 instance oluşturmak.
