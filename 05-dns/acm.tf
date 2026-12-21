
# Request wildcard SSL certificate
resource "aws_acm_certificate" "roboshop" {
  domain_name       = "*.pavani-roboshop.online"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name        = "roboshop-wildcard-certificate"
    Environment = "dev"
  }
}

# Create DNS validation records in Route 53
resource "aws_route53_record" "acm_validation" {
  for_each = {
    for dvo in aws_acm_certificate.roboshop.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  zone_id         = "Z044744814898915565Q6"
  name            = each.value.name
  type            = each.value.type
  ttl             = 60
  records         = [each.value.record]
  allow_overwrite = true
}

# Wait for ACM certificate validation
resource "aws_acm_certificate_validation" "roboshop" {
  certificate_arn = aws_acm_certificate.roboshop.arn

  validation_record_fqdns = [
    for record in aws_route53_record.acm_validation :
    record.fqdn
  ]
}
