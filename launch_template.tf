data "aws_ami" "amazon_linux" {
  most_recent = true
  owners = ["amazon"]
}

resource "aws_launch_template" "web" {
  image_id = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  iam_instance_profile {
    name = aws_iam_instance_profile.profile.name
  }

  network_interfaces {
    associate_public_ip_address = false
    security_groups = [aws_security_group.ec2_sg.id]
  }

  user_data = base64encode(<<EOF
#!/bin/bash
yum update -y
amazon-linux-extras install docker -y
systemctl start docker

aws ecr get-login-password --region ${var.region} | docker login --username AWS --password-stdin ${var.account_id}.dkr.ecr.${var.region}.amazonaws.com
docker run -d -p 80:80 ${var.account_id}.dkr.ecr.${var.region}.amazonaws.com/startup-web:v1
EOF
  )
}
