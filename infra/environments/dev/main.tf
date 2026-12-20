module "finops" {
  source                = "../../modules/finops_core"
  environment           = "dev"
  location              = var.location
  tags                  = var.tags
  monthly_budget_amount = 1000
}
