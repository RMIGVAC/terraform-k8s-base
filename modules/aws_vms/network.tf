resource "aws_security_group" "k8s_sg" {
  name        = "k8s-cluster-sg"
  description = "Permitir comunicacion interna del cluster"

  ingress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    self      = true
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
