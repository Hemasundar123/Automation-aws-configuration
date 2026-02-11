
resource "aws_dynamodb_table" "terraform_locks" {
  name         = "cloud-table-key"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"
  
  lifecycle {
    prevent_destroy = false
  }
  attribute {
    name = "LockID"
    type = "S"
  }
}