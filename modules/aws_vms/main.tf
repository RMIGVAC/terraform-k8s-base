#Nodos Master
resource "aws_instance" "k8s_master" {
  count         = var.num_masters
  ami           = var.ami
  instance_type = var.master_instance_type
  tags = {
    Name = "k8s-master-${count.index}"
    Role = "master"
  }
}

#Nodos Worker
resource "aws_instance" "k8s_worker" {
  count         = var.num_workers
  ami           = var.ami
  instance_type = var.worker_instance_type
  tags =  {
    Name = "k8s-worker-${count.index}"
    Role = "worker"
  }
}
