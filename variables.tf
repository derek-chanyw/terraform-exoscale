variable "exoscale_api_key" {
  type        = string
  description = "Exoscale account API key"
}

variable "exoscale_api_secret" {
  type        = string
  description = "Exoscale account API secret"
}

variable "zone" {
  type        = string
  description = "Exoscale zone name"
}

variable "common_labels" {
  type        = map(string)
  description = "A map of key/value labels common for all resources"
  default     = {}
}

variable "private_network_name" {
  type        = string
  description = "Exoscale private network name"
}

variable "private_network_description" {
  type        = string
  description = "Exoscale private network description"
}

variable "netmask" {
  type        = string
  description = "Private Network mask defining the IPv4 network allowed for static leases"

  validation {
    condition     = can(cidrhost("${var.netmask}/32", 0))
    error_message = "end_ip must be a valid IPv4 address, for example \"192.168.1.254\"."
  }
}

variable "start_ip" {
  type        = string
  description = "Private Network first IPv4 address used by the DHCP service for dynamic leases"

  validation {
    condition     = can(cidrhost("${var.start_ip}/32", 0))
    error_message = "end_ip must be a valid IPv4 address, for example \"192.168.1.254\"."
  }
}

variable "end_ip" {
  type        = string
  description = "Private network last IPv4 address used by the DHCP service for dynamic leases"

  validation {
    condition     = can(cidrhost("${var.end_ip}/32", 0))
    error_message = "end_ip must be a valid IPv4 address, for example \"192.168.1.254\"."
  }
}

variable "private_network_labels" {
  type        = map(string)
  description = "A map of key/value labels for the Private Network"
  default     = {}
}

variable "sks_cluster_name" {
  type        = string
  description = "Scalable Kubernetes Service (SKS) cluster name"
}

variable "service_level" {
  type        = string
  description = "SKS service level of the control plane"
  default     = "starter"

  validation {
    condition     = contains(["pro", "starter"], var.service_level)
    error_message = "Service level must be either \"pro\" or \"starter\"."
  }
}

variable "auto_upgrade" {
  type        = bool
  description = "Enable SKS cluster automatic upgrading of the control plane version"
  default     = false
}

variable "cni" {
  type        = string
  description = "The Container Network Interface plugin that is to be used. Available options are \"calico\" or \"cilium\""

  validation {
    condition     = contains(["calico", "cilium"], var.cni)
    error_message = "CNI must be either \"calico\" or \"cilium\"."
  }
}

variable "sks_cluster_description" {
  type        = string
  description = "Scalable Kubernetes Service cluster description"
}

variable "enable_karpenter" {
  type        = bool
  description = "Indicates whether to deploy Karpenter for cluster autoscaling"
}

variable "enable_kube_proxy" {
  type        = bool
  description = "Indicates whether to deploy the Kubernetes network proxy"
  default     = true
}

variable "exoscale_ccm" {
  type        = bool
  description = "Deploy the Exoscale Cloud Controller Manager in the control plane"
  default     = true
}

variable "exoscale_csi" {
  type        = bool
  description = "Deploy the Exoscale Container Storage Interface on worker nodes"
  default     = false
}

variable "feature_gates" {
  type        = set(string)
  description = "Feature gates options for the cluster"
  default     = []
}

variable "sks_cluster_labels" {
  type        = map(string)
  description = "A map of key/value labels for SKS Cluster"
  default     = {}
}

variable "metrics_server" {
  type        = bool
  description = "Deploy Kubernetes Metrics Server in the control plane"
  default     = true
}

variable "sks_cluster_control_plane_version" {
  type        = string
  description = "The version of the control plane"
  default     = "1.36.2"
}
