output "public_ip"{
value = aws_instance.test-ec2.public_ip
}

 output "sg_id"{
	value = aws_security_group.ssh_sg.id
}
