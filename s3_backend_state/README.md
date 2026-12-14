Hands-on Terraform: AWS S3 Remote Backend and State Management

Project Overview

This project demonstrates how to use Amazon S3 as a remote backend for Terraform state management.

The first configuration creates an S3 bucket for storing Terraform state files and enables bucket versioning to preserve previous state versions. It also configures an S3 remote backend with encryption and state locking.

The second configuration creates two additional S3 buckets for testing purposes.

Part 1 - S3 Remote Backend

Configuration Details

Cloud Provider: AWS

Region: eu-north-1

Remote Backend: Amazon S3

State Bucket: my-tf-remote-state-bucket-akt65

State File Key: env/dev/tf-terraform.tfstate

Encryption: Enabled

State Locking: Enabled with use_lockfile

Bucket Versioning: Enabled

Force Destroy: Enabled

Key Features

Stores Terraform state remotely in Amazon S3.

Enables versioning to keep previous state file versions.

Uses S3 native state locking to prevent concurrent state modifications.

Enables encryption for the remote state file.

Part 2 - S3 Bucket Resources

The second Terraform configuration creates two additional S3 buckets:

my-tf-remote-test-kadir

my-tf-remote-test-kadir1

These buckets are used to practice managing AWS resources with Terraform.

Terraform Commands

terraform init
terraform validate
terraform plan
terraform apply

To migrate an existing local state file to the S3 backend:

terraform init -migrate-state

To destroy the resources:

terraform destroy

Learning Outcomes

Understanding Terraform remote backends.

Storing Terraform state files in Amazon S3.

Enabling S3 bucket versioning.

Using S3 native state locking.

Understanding remote state migration.

Managing multiple S3 buckets with Terraform.

Türkçe Açıklama

Proje Hakkında

Bu projede Terraform state dosyalarının AWS S3 üzerinde uzaktan saklanması ve yönetilmesi öğrenilmektedir.

İlk Terraform yapılandırmasında state dosyalarını saklamak için bir S3 bucket oluşturulur. Bucket versioning etkinleştirilerek state dosyasının önceki sürümlerinin korunması sağlanır. Ayrıca Terraform S3 Remote Backend, şifreleme ve state locking özellikleriyle yapılandırılır.

İkinci Terraform yapılandırmasında ise test amacıyla iki farklı S3 bucket oluşturulur.

Bölüm 1 - S3 Remote Backend

Yapılandırma Bilgileri

Bulut Sağlayıcısı: AWS

Bölge: eu-north-1

Remote Backend: Amazon S3

State Bucket: my-tf-remote-state-bucket-akt65

State Dosyası Yolu: env/dev/tf-terraform.tfstate

Şifreleme: Etkin

State Locking: use_lockfile ile etkin

Bucket Versioning: Etkin

Force Destroy: Etkin

Temel Özellikler

Terraform state dosyalarını AWS S3 üzerinde saklamak.

Versioning ile state dosyasının önceki sürümlerini korumak.

Aynı state üzerinde eş zamanlı değişiklikleri önlemek için S3 native locking kullanmak.

Remote state dosyasının şifrelenmesini sağlamak.

Bölüm 2 - S3 Bucket Kaynakları

İkinci Terraform yapılandırmasında test amacıyla iki ek S3 bucket oluşturulur:

my-tf-remote-test-kadir

my-tf-remote-test-kadir1

Bu kaynaklar Terraform ile AWS S3 kaynaklarının yönetilmesini uygulamalı olarak öğrenmek için kullanılır.

Öğrenme Kazanımları

Terraform Remote Backend mantığını öğrenmek.

State dosyalarını AWS S3 üzerinde saklamak.

S3 Bucket Versioning yapılandırmak.

S3 native state locking kullanmak.

Local state dosyasını remote backend'e taşımak.

Terraform ile birden fazla S3 bucket yönetmek.
