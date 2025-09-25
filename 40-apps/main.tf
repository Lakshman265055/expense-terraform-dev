module "mysql" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  
  ami = data.aws_ami.joindevops.id
  name = "${local.resource_name}-mysql"
  
  create_security_group    = false
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.mysql_sg_id]
  subnet_id     = local.database_subnet_id

  tags = merge(
var.common_tags,
var.mysql_tags,
{
  Name = "${local.resource_name}-mysql"
}
  )
}

module "backend" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  
  ami = data.aws_ami.joindevops.id
  name = "${local.resource_name}-backend"
  
  create_security_group    = false
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.backend_sg_id]
  subnet_id     = local.private_subnet_id

  tags = merge(
var.common_tags,
var.backend_tags,
{
  Name = "${local.resource_name}-backend"
}
  )
}

module "frontend" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  
  ami = data.aws_ami.joindevops.id
  name = "${local.resource_name}-frontend"
  
  create_security_group    = false
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.frontend_sg_id]
  subnet_id     = local.public_subnet_id

  tags = merge(
var.common_tags,
var.frontend_tags,
{
  Name = "${local.resource_name}-frontend"
}
  )
}


module "ansible" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  
  ami = data.aws_ami.joindevops.id
  name = "${local.resource_name}-ansible"
  
  create_security_group    = false
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.ansible_sg_id]
  subnet_id     = local.public_subnet_id
  user_data = file("expense.sh")

  tags = merge(
var.common_tags,
var.ansible_tags,
{
  Name = "${local.resource_name}-ansible"
}
  )
}

# module "records" {
#   source  = "terraform-aws-modules/route53/aws//modules/records"

#   zone_name = var.zone_name

#   records = [
    
#     {
#       name    = "mysql"
#       type    = "A"
#       ttl     = 1
#       records = [
#         module.mysql.private_ip
#       ]
#       allow_overwrite = true
#     },
#     {
#       name    = "backend"
#       type    = "A"
#       ttl     = 1
#       records = [
#         module.backend.private_ip
#       ]
#       allow_overwrite = true
#     },
#     {
#       name    = "frontend"
#       type    = "A"
#       ttl     = 1
#       records = [
#         module.frontend.private_ip
#       ]
#       allow_overwrite = true
#     }
#   ]

# }


resource "aws_route53_record" "mysql" {
  zone_id = var.zone_id
  name    = "mysql"
  type    = "A"
  ttl     = 1
  records = [module.mysql.private_ip]
  allow_overwrite = true
}


resource "aws_route53_record" "frontend" {
  zone_id = var.zone_id
  name    = "frontend"
  type    = "A"
  ttl     = 1
  records = [module.frontend.private_ip]
  allow_overwrite = true
}


resource "aws_route53_record" "backend" {
  zone_id = var.zone_id
  name    = "backend"
  type    = "A"
  ttl     = 1
  records = [module.backend.private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "public" {
  zone_id = var.zone_id
  name    = ""
  type    = "A"
  ttl     = 1
  records = [module.frontend.public_ip]
  allow_overwrite = true
}