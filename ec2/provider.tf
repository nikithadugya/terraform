terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.27.0"
    }
  }
}

provider "aws" {
  # Configuration options
}

###################################################################################################################
### Terraform should know aws tho work cheyali ani so anduke e provider code


### First download AWS CLI and check aws --version in git bash and then give aws configure command to connect aws through aws cli method
### Then Install Terraform and keep that downloaded path of terraform in Environment variables then give command tearrform in git bash success
### Then Terraform aws provider search in google and get code of it and paste it in VCode in Terraform folder as provider.tf that means we are telling Terraform to work with aws
### Then use https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance documentation for creating instances or infra to manage or update infra or instances we are using Tearraform that's it remaining we will follow Ansible only.
### We need to initialize the terraform in git bash in Terraform folder so for that give command as "terraform init" then it will initialize and download few folders in Vscode
### Execute everything in Gitbash only

### Whenever we give terraform apply it will execute all .tf files 