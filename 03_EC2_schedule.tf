module "ec2_scheduler" {
  source = "./modules/EC2_Scheduler"

  project_name          = var.project_name
  project_tag_value     = var.project_name
  function_name         = "lambda_function"
  exclude_name_tag      = "Bastion-Host"
  start_cron            = "cron(0 21 * * ? *)"  # 8h AM UTC+11
  stop_cron             = "cron(0 12 * * ? *)" # 11h PM UTC+11
}

