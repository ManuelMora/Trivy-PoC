provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "data_bucket" {
  bucket = "mi-empresa-datos-secretos-demo"
}

# Vulnerabilidad: Acceso público permitido
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.data_bucket.id
  block_public_acls       = false 
  block_public_policy     = false
}