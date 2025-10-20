output "s3_bucket_name" {
  value = module.s3.bucket_id
}

output "ec2_instance_public_ip" {
  value = module.ec2.public_ip
}

output "rds_endpoint" {
  value = module.rds.endpoint
}
