
resource "aws_security_group" "alb-sg" {
  name        = "alb-sg"
  description = "Allow TCP ports 80 "
  vpc_id      = aws_vpc.ntc-vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Allow HTTP from anywhere
    
  }
  tags = {
    Name = "Max_secure"
  }
   depends_on = [ aws_vpc.ntc-vpc ]
}

resource "aws_security_group" "web-sg" {
  name        = "webserver-sg"
  description = "Allow TCP ports 80 from alb-sg" 
    vpc_id      = aws_vpc.ntc-vpc.id
    ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb-sg.id] # Allow HTTP from ALB SG
  }
  tags = {
    Name = "webserver-sg"
  }
  depends_on = [ aws_vpc.ntc-vpc ]
}