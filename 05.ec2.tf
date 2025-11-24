
resource "aws_instance" "ec2" {
  ami               = "ami-02b297871a94f4b42"
  key_name          = "1307-us-west-2-nov-25"
  count             = 3
  instance_type     = "t2.medium"
  availability_zone = data.aws_availability_zones.available.names[0]
  subnet_id         = aws_subnet.my_public_subnet_01.id
  security_groups   = [aws_security_group.my_sg_01.id, aws_security_group.my_sg_02.id]
  user_data = file("install-appache.sh")
  tags = {
    "Name" = "server-${count.index}+1"
  }
}