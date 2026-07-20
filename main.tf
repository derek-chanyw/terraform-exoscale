resource "exoscale_private_network" "this" {
  name = "vpc-dev-001"
  zone = "ch-gva-2"

  description = ""
  netmask     = "255.255.255.192"
  start_ip    = "10.101.0.1"
  end_ip      = "10.101.0.61"
  labels      = {}
}

resource "exoscale_sks_cluster" "this" {
  name = "sks-dev-001"
  zone = "ch-gva-2"

  service_level                 = "starter"
  auto_upgrade                  = false
  cni                           = "calico"
  create_default_security_group = false
  description                   = ""
  enable_karpenter              = false
  enable_kube_proxy             = true
  exoscale_ccm                  = true
  exoscale_csi                  = false
  feature_gates                 = []
  labels                        = {}
  metrics_server                = true
  version                       = "1.36.2"
}