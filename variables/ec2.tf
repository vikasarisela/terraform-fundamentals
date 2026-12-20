resource "aws_instance" "terraform" {
  count = length(var.instances)
  ami           = var.ami_id
  instance_type = var.environment == "dev" ? "t3.micro" : "t3.medium"
  subnet_id = "subnet-068965af7cdc390de"
  vpc_security_group_ids = [aws_security_group.allow_all_sg.id]
  tags = {
    Name = var.instances[count.index]
    terraform = true
  }
}


resource "aws_security_group" "allow_all_sg" {
  name   = "sg"
  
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

