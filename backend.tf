terraform {
    backend "s3" {
        bucket     = "rdgm-terraform-state-bucket"
        key   = "global/s3/terraform.tfstate"
        region      = "ap-south-1"
        dynamodb_table = "rdgm-terraform-locks"
        encrypt = true
    }
}