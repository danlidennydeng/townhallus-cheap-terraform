terraform {
  backend "s3" {
    bucket              = "townhallus-cheap-tfstate-406396579573-us-east-2"
    key                 = "production/terraform.tfstate"
    region              = "us-east-2"
    allowed_account_ids = ["406396579573"]
    encrypt             = true
    use_lockfile        = true
  }
}
