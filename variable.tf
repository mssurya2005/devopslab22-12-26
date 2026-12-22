variable "ec2_ami_id" {
  description = "The AMI ID for the EC2 instance."
  type        = string
}

variable "ec2_instance_type" {
  description = "The instance type for the EC2 instance."
  type        = string
}

variable "my_ip" {
  description = "Your public IP address, e.g."
  type        = string
}

variable "key_name" {
  description = "The name of the SSH key pair to use for the EC2 instance."
  type        = string
}
variable "public_key" {
  description = "The public key for the SSH key pair."
  type        = string
}
