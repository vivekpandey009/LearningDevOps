provider "google" {
  project = "trail-project-493209"
  region  = "asia-south2"
  zone    = "asia-south2-a"
}

module "compute-engines" {
    source = "./modules/compute_engines"
    instance_name="my-new-instance"
    machine_type="e2-medium"
}