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
