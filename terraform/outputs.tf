output "cluster_name" {
  description = "EKS cluster adı"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_region" {
  description = "EKS cluster region"
  value       = var.aws_region
}