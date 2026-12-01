variable "image_name" {
  description = "Docker image to run"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Name of the container"
  type        = string
  default     = "tf-jenkins-nginx"
}

variable "external_port" {
  description = "Host port mapped to container port 80"
  type        = number
  default     = 8081
}
