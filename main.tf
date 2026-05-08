resource "aws_s3_bucket" "kartik-bucket-tf" {
  bucket = "kartik-bucket-tf"

  tags = {
    Environment = "testing"
    team = "chitkara"
  }
}

resource "aws_instance" "test-ec2" {
    ami = var.ami_id
    instance_type = var.type
    associate_public_ip_address	= true
	vpc_security_group_ids = [
    aws_security_group.ssh_sg.id
  ]    
    key_name = "ssh-lab"


tags = {
              Name = "test-ec2"
              Environment = "testing"
      }
}
