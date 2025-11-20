terraform {
  backend "s3" {
    bucket = "weekutrainsbuck"
    key = "w10_alb_terraform_try/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
    
  }
}