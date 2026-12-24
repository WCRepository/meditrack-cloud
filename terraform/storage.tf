# Stockage des fichiers statiques du site
resource "aws_s3_bucket" "site" {
  bucket_prefix = "meditrack-site-"

  tags = {
    Name    = "MediTrack-Site"
    Project = "MediTrack"
  }
}

# Blocage des acces publics directs au bucket
resource "aws_s3_bucket_public_access_block" "site" {
  bucket = aws_s3_bucket.site.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Chiffrement des fichiers avec AES-256
resource "aws_s3_bucket_server_side_encryption_configuration" "site" {
  bucket = aws_s3_bucket.site.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Affichage du nom du bucket S3
output "bucket_name" {
  value = aws_s3_bucket.site.bucket
}
