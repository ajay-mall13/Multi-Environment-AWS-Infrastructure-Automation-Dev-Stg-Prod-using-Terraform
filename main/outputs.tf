# Output EC2 Public IPs
output "ec2_public_ips" {
  description = "Public IP addresses of EC2 instances"
  value       = aws_instance.my_instance[*].public_ip
}

# Output EC2 Instance IDs
output "ec2_instance_ids" {
  description = "IDs of EC2 instances"
  value       = aws_instance.my_instance[*].id
}

# Output S3 Bucket Name
output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.main.id
}

# Output DynamoDB Table Name
output "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  value       = aws_dynamodb_table.basic-dynamodb-table.name
}

# Output Security Group ID
output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.allow_user_to_connect.id
}
