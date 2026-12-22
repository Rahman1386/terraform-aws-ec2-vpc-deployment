provider "aws" {
  region = "us-east-1"
}

variable "cidr" {
  default = "10.0.0.0/16"
}

resource "aws_key_pair" "example" {
  key_name = "terraform-key-abdul"
  public_key = file("~/.ssh/id_rsa.pub")
}

resource "aws_vpc" "myvpc" {
  cidr_block = var.cidr
}

resource "aws_subnet" "sub1" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = "10.0.0.0/24"
  region = "us-east-1"
  map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.myvpc.id
}

resource "aws_route_table" "RT" {
  vpc_id = aws_vpc.myvpc.id

    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }
}

resource "aws_route_table_association" "rta1" {
  subnet_id = aws_subnet.sub1.id
  route_table_id = aws_route_table.RT.id
}

resource "aws_security_group" "websg" {
    name = "web"
    vpc_id = aws_vpc.myvpc.id

    ingress {
        description = "HTTP for VPC"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
  
    ingress {
        description = "SSH"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = ["0.0.0.0/0"]
    }

        tags = {
          name = "Web-SG"
        }
}

    resource "aws_instance" "server" {
      ami = "ami-0547ecbf0e9b4aeb5"
      instance_type = "t3.micro"
      key_name = aws_key_pair.example.key_name
      subnet_id = aws_subnet.sub1.id
      vpc_security_group_ids = [aws_security_group.websg.id]
      
    
        connection {
          type = "ssh"
          user = "ubuntu"
          private_key = file("~/.ssh/id_rsa")
          host = self.public_ip
        }
    
        provisioner "file" {
          source = "app.py"
          destination = "/home/ubuntu/app.py"
        }

        provisioner "remote-exec" {
          inline = [
            "sudo apt update -y",
            "sudo apt-get install -y python3-flask",
            "cd /home/ubuntu",
            "sudo nohup python3 app.py > app.log 2>&1 &",
            "sleep 2"
       
          ]
        }

    }

    