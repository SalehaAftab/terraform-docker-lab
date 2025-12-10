terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

# ------------------- NGINX CONTAINER -------------------
resource "docker_image" "nginx_img" {
  name = "nginx:latest"
}

resource "docker_container" "nginx" {
  image = docker_image.nginx_img.image_id
  name  = "nginx_server"

  ports {
    internal = 80
    external = 8084
  }
}

# ------------------- JENKINS CONTAINER -------------------
resource "docker_image" "jenkins_img" {
  name = "jenkins/jenkins:lts"
}

resource "docker_container" "jenkins" {
  image = docker_image.jenkins_img.image_id
  name  = "jenkins_server"

  ports {
    internal = 8080
    external = 9090
  }
}
