terraform {
  backend "s3" {
    bucket       = "techfest-terraform-state-515968036809-ap-south-1"
    key          = "techfest/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
