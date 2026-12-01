module "ecr" {
  source  = "../../modules/ecr"
  project = var.project

  repositories = [
    "frontend", "userservice", "contacts",
    "balancereader", "ledgerwriter", "transactionhistory",
    "accounts-db", "ledger-db", "loadgenerator",
  ]
}
