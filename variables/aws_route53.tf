resource "aws_route53_record" "roboshop" {
  count = 2
  zone_id = "Z014834733LO08D12AXOV"
  name    = "${var.instances[count.index]}.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.terraform[count.index].private_ip]
  allow_overwrite = true
  depends_on = [aws_instance.terraform]
}