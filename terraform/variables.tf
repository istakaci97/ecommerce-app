variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "cluster_name" {
  description = "EKS cluster adı"
  type        = string
  default     = "ecommerce-cluster"
}

variable "cluster_version" {
  description = "Kubernetes versiyonu"
  type        = string
  default     = "1.29"
}

variable "node_instance_type" {
  description = "EKS node instance tipi"
  type        = string
  default     = "t3.small"
}

variable "node_desired_count" {
  description = "İstenen node sayısı"
  type        = number
  default     = 1
}

variable "node_min_count" {
  description = "Minimum node sayısı"
  type        = number
  default     = 1
}

variable "node_max_count" {
  description = "Maximum node sayısı"
  type        = number
  default     = 2
}