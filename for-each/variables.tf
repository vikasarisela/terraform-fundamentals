variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
}

variable "instance_type" {
    type = string
   default = "t3.micro"
}

variable "environment" {
   type = string
   default = "dev"
}

variable "instances" {
  type = map
 #default = ["mongodb","sqldb"]
 default = {
    mongodb = "t3.micro"
    mysql = "t2.micro"
 }
  }

  variable "domain_name" {
    type = string
  default = "devopslearning.fun"
    
  }