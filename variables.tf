variable "aws_region" {
  description = "AWS region jahan resources banenge"
  type        = string
  default     = "eu-west-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "AWS key pair name for SSH"
  type        = string
}

variable "ami_id" {
  description = "Ubuntu AMI ID"
  type        = string
}
