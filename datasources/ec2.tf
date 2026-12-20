data "aws_ami" "DevOps_amid" {
   most_recent = true
  owners      = ["973714476881"] 


 filter {
  name   = "virtualization-type"
  values = ["hvm"]
}
  
}

output "devops_ami_id" {
  value = data.aws_ami.DevOps_amid.id
}