# The data source (keep this at the top)
data "aws_ami" "ubuntu_24_04" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "this" {
  # FIX: Use data.aws_ami... instead of var.ami_id
  ami           = data.aws_ami.ubuntu_24_04.id 
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name = "${var.env_name}-ec2"
  }
}