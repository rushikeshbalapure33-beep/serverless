terraform {
  backend "gcs" {
    bucket = "devops-gcp-project-518315-terraform-state"
    prefix = "environments/dev"
  }
}
