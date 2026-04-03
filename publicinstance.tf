resource "aws_instance" "PublicInstance" {
  count                       = var.env == "Dev" ? 3 : 1
  ami                         = lookup(var.ami, var.region)
  key_name                    = lookup(var.key, var.region)
  instance_type               = var.instance_type
  subnet_id                   = element(var.publicsubnet, count.index)
  vpc_security_group_ids      = [var.sg_id]
  associate_public_ip_address = true
  tags = {
    "Name" = "${var.vpc_name}-PublicServer-${count.index + 1}"
  }
  user_data = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
echo "*************************************************************" 
echo "<h1><center>Web-Server-${count.index + 1}</center></h1>" >> /var/www/html/index.nginx-debian.html
EOF
}
