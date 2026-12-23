resource "google_cloud_run_v2_service" "hello_world_prod" {
  name     = "gcp-serverless-app-staging"
  location = var.region
  project  = var.project_id

  ingress = "INGRESS_TRAFFIC_ALL"

  template {
    service_account = "83009252021-compute@developer.gserviceaccount.com"

    timeout = "300s"

    max_instance_request_concurrency = 80

    scaling {
      max_instance_count = 3
    }

    containers {
      image = "asia-south1-docker.pkg.dev/devops-gcp-project-518315/cloud-run-images/gcp-serverless-app:v1"

      ports {
        container_port = 8080
      }

      resources {
        limits = {
          cpu    = "1"
          memory = "512Mi"
        }
      }
    }
  }
}

resource "google_cloud_run_v2_service_iam_member" "prod_public_access" {
  project  = var.project_id
  location = var.region
  name     = google_cloud_run_v2_service.hello_world_prod.name

  role   = "roles/run.invoker"
  member = "allUsers"
}