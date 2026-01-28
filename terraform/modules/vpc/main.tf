resource "aws_vpc" "anime_vpc" {
  cidr_block           = var.cidr_block
  enable_dns_support   = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  tags=merge(var.tags,{
    Name = "${var.env}-vpc"
  })
}

resource "aws_internet_gateway" "anime_internet_gateway" {
  vpc_id = aws_vpc.anime_vpc.id

  tags = merge(var.tags,{
    Name = "${var.env}-igw"
  })
}

resource "aws_subnet" "public_subnet" {
  count = length(var.public_subnet_cidrs)
  vpc_id = aws_vpc.anime_vpc.id
  cidr_block = var.public_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

    tags = merge(var.tags,{
        Name = "${var.env}-public-subnet-${count.index + 1}"
    })
}

resource "aws_subnet" "private_subnet" {
  count = length(var.private_subnet_cidrs)
  vpc_id = aws_vpc.anime_vpc.id
  cidr_block = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

    tags = merge(var.tags,{
        Name = "${var.env}-private-subnet-${count.index + 1}"
    })
}

resource "aws_eip" "anime_eip" {
  count = var.enable_nat_gateway ? (var.single_nat ? 1 : length(aws_subnet.public_subnet)) : 0
  domain = "vpc"

  tags = merge(var.tags,{
    Name = "${var.env}-nat-eip-${count.index + 1}"
  })

  depends_on = [ aws_internet_gateway.anime_internet_gateway ]
}

resource "aws_nat_gateway" "nat_gateway" {
  count = var.enable_nat_gateway ? (var.single_nat ? 1 : length(aws_subnet.public_subnet)) : 0
  allocation_id = aws_eip.anime_eip[count.index].id
  subnet_id = var.single_nat ? aws_subnet.public_subnet[0].id : aws_subnet.public_subnet[count.index].id

  tags = merge(var.tags,{
    Name = "${var.env}-nat-gateway-${count.index + 1}"
  })

  depends_on = [ aws_internet_gateway.anime_internet_gateway ]
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.anime_vpc.id

  route{
     cidr_block = "0.0.0.0/0"
     gateway_id = aws_internet_gateway.anime_internet_gateway.id
  }

  tags = merge(var.tags,{
    Name = "${var.env}-public-rt"
  })
}

# Public-Route-Table-Association
resource "aws_route_table_association" "public_route_table_association" {
  count = length(aws_subnet.public_subnet)
  subnet_id = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public_route_table.id
}

# Private-Route-Table
resource "aws_route_table" "private_route_table" {
    vpc_id = aws_vpc.anime_vpc.id
    count = length(aws_subnet.private_subnet)

    route{
       cidr_block = "0.0.0.0/0"
       nat_gateway_id = var.single_nat ? aws_nat_gateway.nat_gateway[0].id : aws_nat_gateway.nat_gateway[count.index].id
    }

    tags = merge(var.tags,{
      Name = "${var.env}-private-rt-${count.index + 1}"
    })
}

# Private-Route-Table-Association
resource "aws_route_table_association" "private_route_table_association" {
    count = length(aws_subnet.private_subnet)
    subnet_id = aws_subnet.private_subnet[count.index].id
    route_table_id = aws_route_table.private_route_table[count.index].id
}

resource "aws_flow_log" "vpc_flow_log" {
  log_destination      = aws_s3_bucket.anime-box.arn
  log_destination_type = "s3"
  traffic_type         = "ALL"
  vpc_id               = aws_vpc.anime_vpc.id

  tags = merge(var.tags,{
    Name = "${var.env}-vpc-flow-log"
  })
}

resource "aws_s3_bucket" "anime-box" {
  
  bucket = "${var.env}-anime-big-3"
  force_destroy = true
  tags = merge(var.tags,{
    Name = "${var.env}-anime-bucket"
  })
}

resource "aws_iam_role" "flow_log_role" {
  name = "${var.env}-anime-iam-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_role_policy" "flow_logs" {
    role = aws_iam_role.flow_log_role.name
    
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
        {
            Effect = "Allow"
            Action = [
            "s3:PutObject",
            "s3:GetBucketAcl"
            ]
            Resource = ["${aws_s3_bucket.anime-box.arn}/*"]
        }
        ]
    })
}