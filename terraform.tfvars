project     = "clc16"
environment = "PRD"
region      = "us-east-1"
vpc_cidr    = "10.0.0.0/16"
vpc_name    = "Terraform-Gabriel-Cardozo-Marques-da-Silva-TF"

subnet_layout = {
  "us-east-1a" = {
    public_netnum  = 1
    private_netnum = 11
  }

  "us-east-1c" = {
    public_netnum  = 2
    private_netnum = 12
  }
}
