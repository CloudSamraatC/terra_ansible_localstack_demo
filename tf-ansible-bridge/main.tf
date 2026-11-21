terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
  }
}

resource "aws_instance" "web_node" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.micro"

  tags = {
    Name = "localstack-web-01"
    Env  = "staging"
  }
}

resource "local_file" "ansible_inventory" {
  content = <<-EOT
    [webservers]
    ${aws_instance.web_node.tags["Name"]} ansible_host=${aws_instance.web_node.private_ip} env_name=${aws_instance.web_node.tags["Env"]}
  EOT
  filename = "${path.module}/../ansible-lab/dynamic_inventory.ini"
}

output "instance_private_ip" {
  value = aws_instance.web_node.private_ip
}
