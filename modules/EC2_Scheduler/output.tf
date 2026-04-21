output "lambda_function_name" {
  value = aws_lambda_function.ec2_scheduler.function_name
}

output "cloudwatch_start_rule" {
  value = aws_cloudwatch_event_rule.start_ec2.name
}

output "cloudwatch_stop_rule" {
  value = aws_cloudwatch_event_rule.stop_ec2.name
}
