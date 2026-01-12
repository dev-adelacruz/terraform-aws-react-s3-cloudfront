output "s3_bucket_id" {
  description = "ID of the S3 bucket"
  value       = aws_s3_bucket.web_bucket.id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.web_bucket.arn
}

output "s3_bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.web_bucket.bucket_domain_name
}

output "cloudfront_distribution_id" {
  description = "ID of the CloudFront distribution"
  value       = aws_cloudfront_distribution.web_distribution.id
}

output "cloudfront_distribution_arn" {
  description = "ARN of the CloudFront distribution"
  value       = aws_cloudfront_distribution.web_distribution.arn
}

output "cloudfront_distribution_domain_name" {
  description = "Domain name of the CloudFront distribution (e.g., d1234.cloudfront.net)"
  value       = aws_cloudfront_distribution.web_distribution.domain_name
}

output "cloudfront_distribution_hosted_zone_id" {
  description = "Hosted zone ID of the CloudFront distribution"
  value       = aws_cloudfront_distribution.web_distribution.hosted_zone_id
}

output "website_url" {
  description = "URL of the website (CloudFront or S3)"
  value       = var.domain_name != "" ? "https://${var.domain_name}" : aws_cloudfront_distribution.web_distribution.domain_name
}

output "acm_certificate_arn" {
  description = "ARN of the ACM certificate (if created)"
  value       = var.create_acm_certificate ? aws_acm_certificate.cert[0].arn : null
}
