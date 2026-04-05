variable "name" {
  description = "VPC name"
  type        = string
  default     = "eks-falco-vpc"
}

variable "cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "private_subnets" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
}

variable "public_subnets" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
}


variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "eks-falco"
}


variable "instance_type" {
  description = "EC2 instance type for the managed node group"
  type        = string
}

  
