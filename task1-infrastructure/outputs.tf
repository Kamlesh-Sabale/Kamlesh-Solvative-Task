output "api_gateway_url" {
  value       = "${aws_api_gateway_deployment.media_deployment.invoke_url}/media"
  description = "API Gateway endpoint URL"
}

output "cloudfront_domain" {
  value       = aws_cloudfront_distribution.media_distribution.domain_name
  description = "CloudFront distribution domain"
}

output "s3_bucket_name" {
  value       = aws_s3_bucket.media_bucket.bucket
  description = "S3 bucket for media content"
}

output "dynamodb_table_name" {
  value       = aws_dynamodb_table.media_metadata.name
  description = "DynamoDB table for metadata"
}
