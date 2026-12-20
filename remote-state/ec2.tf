resource "aws_instance" "terraform" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id = "subnet-068965af7cdc390de"

  tags = {
    Name = "example_ec2"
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

