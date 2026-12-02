locals {
  tags = {
    Environment = var.environment
    Owner = var.owner
    BusinessUnit = var.business_unit
    CostCenter = var.cost_center
  }
}