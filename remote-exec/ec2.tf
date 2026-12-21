resource "aws_instance" "terraform" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id = "subnet-068965af7cdc390de"

  tags = {
    Name = "example_ec2"
    terraform = true
  }

provisioner "local-exec" {
  command = <<-EOT
    echo "Instance ${self.id} created with IP: ${self.public_ip}" >> instance_log.txt
    echo "Inventory updated successfully."
  EOT
}



connection {
    type        = "ssh"
    user        = "ec2-user" # Use "ubuntu" for Ubuntu AMIs
    password = "DevOps321"
    host        = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [ 
      "sudo dnf install -y nginx",
      "sudo systemctl enable --now nginx",
     ]
  }

   provisioner "remote-exec" {
    when = destroy
    inline = [ 
       "sudo systemctl disble nginx"
     ]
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

