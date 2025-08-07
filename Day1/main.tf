# ------------------ Provider Configuration ------------------

# Specify the cloud provider and region (AWS in this case)
provider "aws" {
  region = "us-east-1"   # You can change this to your preferred AWS region
}

# ------------------ EC2 Instance Resource ------------------

# Define the EC2 instance resource
resource "aws_instance" "day1" {
  
  # Amazon Machine Image (AMI) ID for Amazon Linux 2
  # Make sure this AMI ID is valid in the region you've selected
  ami           = "ami-020cba7c55df1f615"   # ubuntu in us-east-1

  # Instance type (t2.micro is free-tier eligible)
  instance_type = "t2.micro"

  # Tags help identify and organize your AWS resources
  tags = {
    Name = "Day1-Instance"   # Name tag to identify your instance in AWS Console
  }
}

# ------------------ Notes ------------------

# After saving this file, run the following Terraform commands:
# 1. terraform init     => Initializes the project and downloads AWS provider
# 2. terraform plan     => Shows what will be created
# 3. terraform apply    => Creates the EC2 instance
# 4. terraform destroy  => Deletes the instance (optional cleanup)
