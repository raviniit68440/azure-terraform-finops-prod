module "finops" {
  source                = "../../modules/finops_core"
  environment           = "prod"
  location              = var.location
  tags                  = var.tags
  monthly_budget_amount = 10000
}
