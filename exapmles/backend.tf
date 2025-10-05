terraform {
    backend "s3" {
        bucket = "anegi-terraformstate-bucket"
        key    = "terraform.tfstate"
        region = "ap-south-1"
        encrypt = true
        profile = "dev"
    }
}