variable "ami_id" {
    type = string
  default = "ami-0055977a6e828a4f4"
}

variable "instance_type" {
    type = string
  default = "t3.micro"
}

variable "environment" {
  default = "dev"
}


variable "project" {
  default = "roboshop"
}

variable "common_tags" {
    type = map
    default = {
        Terraform = "true"
        Project = "roboshop"
        Environment = "dev"
    }
}

variable "ingress_ports" {
  type = list
  default = [22,2206,80,443]
}