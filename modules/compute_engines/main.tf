terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
      version = "6.8.0"
    }
  }
}

provider "google" {
  project = "trail-project-493209"
  region  = "asia-south2"
  zone    = "asia-south2-a"
}

resource "google_service_account" "default" {
  account_id   = "demo-service-acc"
  display_name = "Custom terraform SA for VM Instance"
}

resource "google_compute_instance" "default" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = "asia-south2-a"

  tags = ["http-server", "https-server"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-minimal-2510-amd64"
      labels = {
        my_label = "terraformimagedemo"
      }
    }
  }

  // Local SSD disk
#   scratch_disk {
#     interface = "NVME"
#   }

  network_interface {
    network = "default"

    access_config {
      // Ephemeral public IP
    }
  }

 metadata = {
  env       = "dev"
  app       = "nginx"
  enable-oslogin = "TRUE"
}

  metadata_startup_script = "echo hi > /test.txt"

  service_account {
    # Google recommends custom service accounts that have cloud-platform scope and permissions granted via IAM Roles.
    email  = google_service_account.default.email
    scopes = ["cloud-platform"]
  }
}
