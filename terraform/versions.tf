terraform {
  backend "s3" {
    bucket       = "primus-capstone-696923547072-eu-north-1-tfstate"
    key          = "primus-capstone/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}


