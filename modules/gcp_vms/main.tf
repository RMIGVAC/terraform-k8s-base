# Nodos MASTER
resource "google_compute_instance" "master" {
  count        = var.num_masters
  name         = "master-${count.index}"
  machine_type = "e2-medium" 

  boot_disk {
    initialize_params {
      image = var.image_id
      size  = 100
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
  machine_type = "e2-standard-4" 
  
  boot_disk {
    initialize_params {
      image = var.image_id
      size  = 200 
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.k8s_subnet.name
  }
}
