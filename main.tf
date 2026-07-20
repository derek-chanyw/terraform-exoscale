resource "exoscale_private_network" "this" {
  name = var.private_network_name
  zone = var.zone

  description = var.private_network_description
  netmask     = var.netmask
  start_ip    = var.start_ip
  end_ip      = var.end_ip
  labels      = merge(var.common_labels, var.private_network_labels)
}

resource "exoscale_sks_cluster" "this" {
  name = var.sks_cluster_name
  zone = var.zone

	service_level                 = var.service_level
  auto_upgrade                  = var.auto_upgrade
  cni                           = var.cni
  description                   = var.sks_cluster_description
  enable_karpenter              = var.enable_karpenter
  enable_kube_proxy             = var.enable_kube_proxy
  exoscale_ccm                  = var.exoscale_ccm
  exoscale_csi                  = var.exoscale_csi
  feature_gates                 = var.feature_gates
  labels                        = merge(var.common_labels, var.sks_cluster_labels)
  metrics_server                = var.metrics_server
  version                       = var.sks_cluster_control_plane_version
}