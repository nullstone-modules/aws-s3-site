output "region" {
  value       = local.region
  description = "string ||| The region where the S3 bucket resides."
}

output "bucket_arn" {
  value       = aws_s3_bucket.this.arn
  description = "string ||| The ARN of the created S3 bucket."
}

output "bucket_name" {
  value       = aws_s3_bucket.this.bucket
  description = "string ||| The name of the created S3 bucket."
}

output "artifacts_bucket_name" {
  value       = aws_s3_bucket.this.bucket
  description = "string ||| The name of the created S3 bucket."
}

output "artifacts_key_template" {
  value       = local.artifacts_key_template
  description = "string ||| Template for s3 directory where files are placed."
}

output "deployer" {
  value       = module.scaffold.deployer
  description = "object({ role_arn: string, session_duration: number }) ||| An IAM role with explicit privilege to deploy to the S3 bucket. Assumable by the Nullstone agent."
}

output "env_vars_filename" {
  value       = var.env_vars_filename
  description = "string ||| The name of the S3 Object that contains a json-encoded configuration file with environment variables."
}

output "cache_control_rules" {
  description = "object ||| Cache-Control rules consumed by the Nullstone deployer when uploading site artifacts. Null when revalidation is disabled."
  value = var.revalidate_html_pages ? {
    revalidate_globs  = local.revalidate_globs
    revalidate_header = "no-cache"
    immutable_header  = "public, max-age=31536000, immutable"
  } : null
}

output "cdn_ids" {
  value = local.cdn_ids
}

output "private_urls" {
  value       = local.private_urls
  description = "list(string) ||| A list of URLs only accessible inside the network"
}

output "public_urls" {
  value       = local.public_urls
  description = "list(string) ||| A list of URLs accessible to the public"
}

output "log_provider" {
  value       = "cloudwatch"
  description = "string ||| 'cloudwatch'"
}

output "log_group_name" {
  value       = module.scaffold.log_group.name
  description = "string ||| The name of the Cloudwatch Log Group where logs are stored."
}

output "log_reader" {
  value       = module.scaffold.log_reader
  description = "object({ role_arn: string, session_duration: number }) ||| An IAM role with explicit privilege to read logs from Cloudwatch. Assumable by the Nullstone agent."
}

output "metrics_provider" {
  value       = "cloudwatch"
  description = "string ||| 'cloudwatch'"
}

output "metrics_reader" {
  value       = module.scaffold.log_reader
  description = "object({ role_arn: string, session_duration: number }) ||| An IAM role with explicit privilege to read metrics from Cloudwatch. Assumable by the Nullstone agent."
}

output "metrics_mappings" {
  value = local.metrics_mappings
}
