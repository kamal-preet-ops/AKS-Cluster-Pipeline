resource "azurerm_resource_group" "AKS1" {
  name     = "Dev_Cluster_RG_"
  location = "westeurope"
}

resource "azurerm_kubernetes_cluster" "AKSC1" {
  name                = "Dev_AKS_Cluster"
  location            = azurerm_resource_group.AKS1.location
  resource_group_name = azurerm_resource_group.AKS1.name
  dns_prefix          = "kamalcluster"
  
default_node_pool {
    name                = "agentpool"
    vm_size             = "Standard_DC2s_v3"
    zones               = ["3"]
    
    # Is line ko sahi kiya hai:
    auto_scaling_enabled = true
    min_count            = 1
    max_count            = 1
    node_count           = 1
    
    type                = "VirtualMachineScaleSets" 
  }
  identity {
    type = "SystemAssigned"
  }

  tags = {
    Environment = "Production"
  }
}

output "client_certificate" {
  value     = azurerm_kubernetes_cluster.AKSC1.kube_config[0].client_certificate
  sensitive = true
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.AKSC1.kube_config_raw
  sensitive = true
}