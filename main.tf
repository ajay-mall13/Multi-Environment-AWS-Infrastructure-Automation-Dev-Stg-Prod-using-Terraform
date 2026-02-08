# dev-infra
module "dev-infra" {
    source = "./ajay"
    env = "dev"
    instance_count = 1
    instance_type = "t2.micro"
    ami = "ami-0d64bb532e0502c46"
    volume_size = 10
    bucket_name = "terraform-app-bucket"
    hash_key = "StudentId"
}

# stg-infra
module "stg-infra" {
    source = "./ajay"
    env = "stg"
    instance_count = 1
    instance_type = "t2.small"
    ami = "ami-0d64bb532e0502c46"
    volume_size = 10
    bucket_name = "terraform-app-bucket"
    hash_key = "StudentId"
}

# prd-infra
module "prd-infra" {
    source = "./ajay"
    env = "prd"
    instance_count = 2
    instance_type = "t2.micro"
    ami = "ami-0d64bb532e0502c46"
    volume_size = 10
    bucket_name = "terraform-app-bucket"
    hash_key = "StudentId"
}

