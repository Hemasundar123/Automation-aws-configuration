resource "aws_s3_bucket" "tf_state" {
  bucket = "cloud-anime-state"
  
  force_destroy = true
  tags = {
    Environment = "dev-backend-tf"
  }
}