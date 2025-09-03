resource "aws_instance" "this" {
  ami           = "ami-0c7217cdde317cfec" # Amazon Linux 2 (change per region)
  instance_type = "t3.micro"
  subnet_id     = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
  key_name      = "hello-world-demo"

  tags = {
    Name = "${var.project}-ec2"
  }
}
