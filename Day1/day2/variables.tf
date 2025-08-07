variable "aws_region" {
  description = "AWS region to deploy the instance"
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for EC2"
  default     = "ami-020cba7c55df1f615"  # Replace with a valid AMI in your region
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "key_name" {
  description = "Existing AWS Key Pair name for SSH access"
  default     = "shubham"  # Replace with your actual key name
}
