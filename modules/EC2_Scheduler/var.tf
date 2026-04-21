variable "project_name" {
  description = "project name"
  type        = string
}

variable "project_tag_value" {
  description = "detect tag for the applied instance"
  type        = string
}

variable "exclude_name_tag" {
  description = "detect tag for the exclude instance"
  type        = string
}

variable "start_cron" {
  description = "Cron schedule for starting instances"
  type        = string
}

variable "stop_cron" {
  description = "Cron schedule for stopping instances"
  type        = string
}

variable "function_name" {
  description = "function_name"
  type        = string
}
