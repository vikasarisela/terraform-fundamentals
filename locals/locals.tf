

locals {
    ami_id = "ami-0055977a6e828a4f4"
  common_name = "${var.project}-${var.environment}"

  ec2_tags = merge(var.common_tags, {

    Name = "${local.common_name}-local-demo"

  }
  )
}