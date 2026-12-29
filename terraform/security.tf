resource "aws_security_group" "wazuh" {
  name        = "vigil-wazuh"
  description = "Wazuh server"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "vigil-wazuh"
  }
}


resource "aws_vpc_security_group_ingress_rule" "wazuh_agents" {
  security_group_id = aws_security_group.wazuh.id
  ip_protocol       = "tcp"
  from_port         = 1514
  to_port           = 1515
  cidr_ipv4         = "10.0.0.0/16"
}

resource "aws_vpc_security_group_egress_rule" "wazuh_all" {
  security_group_id = aws_security_group.wazuh.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}


resource "aws_security_group" "web" {
  name        = "vigil-web"
  description = "Web server"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "vigil-web"
  }
}

resource "aws_vpc_security_group_ingress_rule" "web_http_from_attacker" {
  security_group_id            = aws_security_group.web.id
  ip_protocol                  = "tcp"
  from_port                    = 80
  to_port                      = 80
  referenced_security_group_id = aws_security_group.attacker.id
}

resource "aws_vpc_security_group_egress_rule" "web_all" {
  security_group_id = aws_security_group.web.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_security_group" "db" {
  name        = "vigil-db"
  description = "Database server"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "vigil-db"
  }
}

resource "aws_vpc_security_group_ingress_rule" "db_mysql_from_web" {
  security_group_id            = aws_security_group.db.id
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306
  referenced_security_group_id = aws_security_group.web.id
}

resource "aws_vpc_security_group_egress_rule" "db_all" {
  security_group_id = aws_security_group.db.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}


resource "aws_security_group" "attacker" {
  name        = "vigil-attacker"
  description = "attacker server"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "vigil-attacker"
  }
}

resource "aws_vpc_security_group_egress_rule" "attacker_all" {
  security_group_id = aws_security_group.attacker.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}


resource "aws_vpc_security_group_ingress_rule" "web_ssh_lab_exception" {
  count                        = var.lab_ssh_exception ? 1 : 0
  security_group_id            = aws_security_group.web.id
  ip_protocol                  = "tcp"
  from_port                    = 22
  to_port                      = 22
  referenced_security_group_id = aws_security_group.attacker.id
}