# Shop DNS record
resource "aws_route53_record" "shop" {
  zone_id = "Z044744814898915565Q6"
  name    = "shop.pavani-roboshop.online"
  type    = "A"

  alias {
    name                   = "k8s-roboshop-roboshop-a680bc71d5-1144819468.us-east-1.elb.amazonaws.com"
    zone_id                = "Z35SXDOTRQ7X7K"
    evaluate_target_health = false
  }
}

# Catalogue DNS record
resource "aws_route53_record" "catalogue" {
  zone_id = "Z044744814898915565Q6"
  name    = "catalogue.pavani-roboshop.online"
  type    = "A"

  alias {
    name                   = "k8s-roboshop-roboshop-a680bc71d5-1144819468.us-east-1.elb.amazonaws.com"
    zone_id                = "Z35SXDOTRQ7X7K"
    evaluate_target_health = false
  }
}

# User DNS record
resource "aws_route53_record" "user" {
  zone_id = "Z044744814898915565Q6"
  name    = "user.pavani-roboshop.online"
  type    = "A"

  alias {
    name                   = "k8s-roboshop-roboshop-a680bc71d5-1144819468.us-east-1.elb.amazonaws.com"
    zone_id                = "Z35SXDOTRQ7X7K"
    evaluate_target_health = false
  }
}

# Cart DNS record
resource "aws_route53_record" "cart" {
  zone_id = "Z044744814898915565Q6"
  name    = "cart.pavani-roboshop.online"
  type    = "A"

  alias {
    name                   = "k8s-roboshop-roboshop-a680bc71d5-1144819468.us-east-1.elb.amazonaws.com"
    zone_id                = "Z35SXDOTRQ7X7K"
    evaluate_target_health = false
  }
}

# Shipping DNS record
resource "aws_route53_record" "shipping" {
  zone_id = "Z044744814898915565Q6"
  name    = "shipping.pavani-roboshop.online"
  type    = "A"

  alias {
    name                   = "k8s-roboshop-roboshop-a680bc71d5-1144819468.us-east-1.elb.amazonaws.com"
    zone_id                = "Z35SXDOTRQ7X7K"
    evaluate_target_health = false
  }
}

# Payment DNS record
resource "aws_route53_record" "payment" {
  zone_id = "Z044744814898915565Q6"
  name    = "payment.pavani-roboshop.online"
  type    = "A"

  alias {
    name                   = "k8s-roboshop-roboshop-a680bc71d5-1144819468.us-east-1.elb.amazonaws.com"
    zone_id                = "Z35SXDOTRQ7X7K"
    evaluate_target_health = false
  }
}
