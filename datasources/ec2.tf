data "aws_ami" "mongodbinfo" {
   most_recent = true
  owners      = ["973714476881"] 


  filter {
    name = "Virtualization"
    values = [ "hvm" ]
  
}
  
}