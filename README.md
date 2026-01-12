# Terraform AWS React S3 CloudFront Module

A Terraform module for deploying React (or any static) applications to AWS S3 and CloudFront with best practices.

## Features

- **Static Website Hosting**: S3 bucket configured for static website hosting
- **CloudFront CDN**: Global content delivery with edge caching
- **Security**: Origin Access Identity (OAI) to restrict S3 access to CloudFront only
- **HTTPS**: Enforced HTTPS with ACM certificate (optional)
- **Custom Domain**: Route53 DNS records (optional)
- **Cache Invalidation**: Built-in support for CloudFront cache invalidation
- **Logging**: Access logs for both S3 and CloudFront (optional)
- **Compression**: Gzip compression for supported content types

## Usage

### Basic Example

```hcl
module "react_app" {
  source = "github.com/your-org/terraform-aws-react-s3-cloudfront"

  project_name = "my-react-app"
  environment  = "production"
}
```

### Example with Custom Domain

```hcl
module "react_app" {
  source = "github.com/your-org/terraform-aws-react-s3-cloudfront"

  project_name         = "my-react-app"
  environment          = "production"
  domain_name          = "app.example.com"
  create_acm_certificate = true
  route53_zone_id      = "Z1234567890"
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 4.0 |

## Providers

| Name | Version |
|------|---------|
| aws | >= 4.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_name | Name of the project (used for resource naming) | `string` | n/a | yes |
| environment | Deployment environment (e.g., dev, staging, prod) | `string` | `"dev"` | no |
| region | AWS region for resources | `string` | `"us-east-1"` | no |
| domain_name | Custom domain name for the application (optional) | `string` | `""` | no |
| create_acm_certificate | Whether to create ACM certificate for custom domain | `bool` | `false` | no |
| route53_zone_id | Route53 zone ID for DNS records (required if using custom domain) | `string` | `""` | no |
| enable_s3_logging | Enable S3 access logging | `bool` | `false` | no |
| enable_cloudfront_logging | Enable CloudFront access logging | `bool` | `false` | no |
| cloudfront_price_class | CloudFront price class (PriceClass_100, PriceClass_200, PriceClass_All) | `string` | `"PriceClass_100"` | no |
| cloudfront_min_ttl | Minimum TTL for CloudFront cache | `number` | `0` | no |
| cloudfront_default_ttl | Default TTL for CloudFront cache | `number` | `3600` | no |
| cloudfront_max_ttl | Maximum TTL for CloudFront cache | `number` | `86400` | no |
| s3_versioning | Enable S3 versioning | `bool` | `true` | no |
| tags | Additional tags for resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| s3_bucket_id | ID of the S3 bucket |
| s3_bucket_arn | ARN of the S3 bucket |
| s3_bucket_domain_name | Domain name of the S3 bucket |
| cloudfront_distribution_id | ID of the CloudFront distribution |
| cloudfront_distribution_arn | ARN of the CloudFront distribution |
| cloudfront_distribution_domain_name | Domain name of the CloudFront distribution (e.g., d1234.cloudfront.net) |
| cloudfront_distribution_hosted_zone_id | Hosted zone ID of the CloudFront distribution |
| website_url | URL of the website (CloudFront or S3) |
| acm_certificate_arn | ARN of the ACM certificate (if created) |

## Module Development

### Testing

The module includes examples in the `examples/` directory. You can test the module by:

1. Navigate to an example directory
2. Run `terraform init`
3. Run `terraform plan`

### Releasing

This module uses GitHub Actions for automated testing and releasing. To release a new version:

1. Update the version in `versions.tf`
2. Create a Git tag (e.g., `v1.0.0`)
3. Push the tag to trigger the release workflow

## License

MIT
