resource "google_compute_firewall" "k8s_internal" {
  name    = "k8s-allow-internal"
  network = "default"

  allow {
    protocol = "tcp"
  }
  allow {
    protocol = "udp"
  }
  allow {
    protocol = "icmp"
  }
}
