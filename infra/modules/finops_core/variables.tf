variable "environment" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
variable "monthly_budget_amount" {
  type    = number
  default = 5000
}
variable "alert_emails" {
  type    = list(string)
  default = ["finops@example.com"]
}
