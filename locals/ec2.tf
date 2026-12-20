resource "aws_instance" "terraform" {
  ami           = local.ami_id
  instance_type = var.instance_type
  subnet_id = "subnet-068965af7cdc390de"

  tags = local.ec2_tags

  provisioner "local-exec" {
    command = "echo ${self.private_ip} > inventory"
    on_failure = continue
  }
}


resource "aws_security_group" "allow_all_sg" {
  name   = "sg"
  
dynamic "ingress" {
  for_each = toset(var.ingress_ports)
  content {
    from_port       = ingress.value
    to_port         = ingress.value
    protocol        = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]  
  }
}

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]  
    
  }
 
   ingress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]  
    
  }
   
  tags = {
    Name = "allow_all_sg"
    terraform = true
  }
    }

