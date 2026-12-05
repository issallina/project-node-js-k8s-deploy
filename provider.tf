terraform {
  required_version = ">= 1.5.0"

  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.13"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "k8s-project-aks"
}

provider "helm" {
  kubernetes {
    config_path    = "~/.kube/config"
    config_context = "k8s-project-aks"
  }
}
