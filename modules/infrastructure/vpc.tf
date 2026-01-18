#VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true  
  enable_dns_hostnames = true  
  
  tags = {
    Name    = "${var.project_name}-vpc"
    Env     = var.environment
    Owner   = var.owner
  }
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "${var.project_name}-igw"
    Env     = var.environment
    Owner   = var.owner
  }
}

# Subredes publicas
resource "aws_subnet" "public" {
  count                   = length(var.subnet_publicas_cidr)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_publicas_cidr[count.index]
  availability_zone       = var.azs[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name    = "${var.project_name}-public-subnet-${count.index + 1}"
    Env     = var.environment
    Owner   = var.owner
    Type    = "Public"
  }
}

# Subredes Privadas 
resource "aws_subnet" "private" {
  count             = length(var.subnet_privadas_cidr)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_privadas_cidr[count.index]
  availability_zone = var.azs[count.index]
    
  tags = {
    Name    = "${var.project_name}-private-subnet-${count.index + 1}"
    Env     = var.environment
    Owner   = var.owner
    Type    = "Private"
  }
}

# Subredes Privadas para las bases de datos
resource "aws_subnet" "private_db" {
  count             = length(var.subnet_db_privadas_cidr)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_db_privadas_cidr[count.index]
  availability_zone = var.azs[count.index]
    
  tags = {
    Name    = "${var.project_name}-private-db-subnet-${count.index + 1}"
    Env     = var.environment
    Owner   = var.owner
    Type    = "Private-DB"
  }
}

# EIP para el natgateway
resource "aws_eip" "nat" {
  count = length(var.subnet_publicas_cidr)
  domain = "vpc"
  
  tags = {
    Name = "${var.project_name}-nat-eip-${count.index + 1}"
  }
}

# NAT Gateways
resource "aws_nat_gateway" "main" {
  count = length(var.subnet_publicas_cidr)
  
  allocation_id = aws_eip.nat[count.index].id
  subnet_id     = aws_subnet.public[count.index].id

  tags = {
    Name = "${var.project_name}-nat-gw-${count.index + 1}"
  }

  depends_on = [aws_internet_gateway.main]
}

# Tabla de Rutas publica
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id  
  }

  tags = {
    Name    = "${var.project_name}-public-rt"
    Env     = var.environment
  }
}

# Asociacion de las subredes publicas
resource "aws_route_table_association" "public" {
  count          = length(aws_subnet.public)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# Tablas de Rutas Privadas con NAT
resource "aws_route_table" "private_with_nat" {
  count  = length(var.subnet_privadas_cidr)
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main[count.index % length(aws_nat_gateway.main)].id
  }

  route {
    cidr_block = var.vpc_cidr
    gateway_id = "local"
  }

  tags = {
    Name = "${var.project_name}-private-rt-nat-${count.index + 1}"
  }
}

# Asociacion de subredes privadas
resource "aws_route_table_association" "private" {
  for_each = { for k, v in aws_subnet.private : k => v }

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private_with_nat[tonumber(each.key) % length(aws_route_table.private_with_nat)].id

  lifecycle {
    create_before_destroy = true
  }
}

# Grupo de Subredes para Aurora
resource "aws_db_subnet_group" "aurora" {
  name       = "${var.project_name}-aurora-subnet-group"
  subnet_ids = aws_subnet.private_db[*].id

  tags = {
    Name  = "${var.project_name}-aurora-subnet-group"
    Env   = var.environment
    Owner = var.owner
  }
}