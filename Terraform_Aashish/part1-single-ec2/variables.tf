variable "aws_region" {
  default = "us-east-1"
}

variable "ami_id" {
  description = "Ubuntu 22.04 LTS AMI"
  default     = "ami-0c7217cdde317cfec"
}

variable "instance_type" {
  default = "t2.micro"
}
