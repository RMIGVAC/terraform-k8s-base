# Nodos MASTER
resource "google_compute_instance" "master" {
  count        = var.num_masters
  name         = "master-${count.index}"
  machine_type = var.master_machine_type 

  boot_disk {
    initialize_params {
      image = var.image_id
      size  = var.master_disk_size
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.k8s_subnet.name
  }
}

# Nodos WORKER 
resource "google_compute_instance" "worker" {
  count        = var.num_workers
  name         = "worker-${count.index}"
  machine_type = var.worker_machine_type 
  
  boot_disk {
    initialize_params {
      image = var.image_id
      size  = var.worker_disk_size 
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.k8s_subnet.name
  }
}
