data "aws_ami" "al" {
  most_recent = true
  owners      = ["amazon"] # Canonical

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "example" {
  ami           = data.aws_ami.al.id
  instance_type = "t3.micro"
}

