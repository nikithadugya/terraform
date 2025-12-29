resource "aws_instance" "terraform" {
  ami = "ami-09c813fb71547fc4f"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_all.id]  ### it uses our created security and id to our instance before it is default securityid 
  tags = {
    Name = "terraform"
    Terraform = "true"
  }
}

################## below code is to create a security group of our own allow-all ###################
resource "aws_security_group" "allow_all" {
  name   = "allow all"

  egress {
    from_port       = 0 ## from port 0 to port 0 means allows all ports 
    to_port         = 0
    protocol        = "-1" ## -1 means all protocols
    cidr_blocks     = ["0.0.0.0/0"] ##internet
  }

egress {
    from_port       = 0 ## from port 0 to port 0 means allows all ports 
    to_port         = 0
    protocol        = "-1" ## -1 means all protocols
    cidr_blocks     = ["0.0.0.0/0"] ##internet
}

tags = {
  Name = "allow-all" ### this to show in aws 
}

}

### Give command as terraform plan ---> it will show all changes, terraform apply ---> it will execute and create the terraform instance.


### terraform -auto-approve  ---> it automatically approves
############ Basic setup till here 
##################### ### Execute everything in Gitbash only