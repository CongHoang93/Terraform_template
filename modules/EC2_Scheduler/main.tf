# IAM Role for Lambda
resource "aws_iam_role" "lambda_role" {
  name = "${var.project_name}-ec2-scheduler-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# Attach policies for EC2 and logs
resource "aws_iam_policy_attachment" "lambda_attach_ec2_policy" {
  name       = "${var.project_name}-attach-ec2-policy"
  roles      = [aws_iam_role.lambda_role.name]
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_policy_attachment" "lambda_attach_ec2_full_access" {
  name       = "${var.project_name}-attach-ec2-full-access"
  roles      = [aws_iam_role.lambda_role.name]
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
}

# Lambda Function
resource "aws_lambda_function" "ec2_scheduler" {
  function_name = "${var.project_name}-ec2-scheduler"
  runtime       = "python3.11"
  handler       = "lambda_function.lambda_handler"
  role          = aws_iam_role.lambda_role.arn

  filename         = "${path.module}/lambda/${var.function_name}.zip"
  source_code_hash = filebase64sha256("${path.module}/lambda/${var.function_name}.zip")

  environment {
    variables = {
      PROJECT_TAG_VALUE = var.project_tag_value
      EXCLUDE_NAME_TAG  = var.exclude_name_tag
    }
  }
}

# CloudWatch Event Rules
resource "aws_cloudwatch_event_rule" "start_ec2" {
  name                = "${var.project_name}-start-ec2-rule"
  schedule_expression = var.start_cron
}

resource "aws_cloudwatch_event_rule" "stop_ec2" {
  name                = "${var.project_name}-stop-ec2-rule"
  schedule_expression = var.stop_cron
}

# CloudWatch Event Targets
resource "aws_cloudwatch_event_target" "start_target" {
  rule      = aws_cloudwatch_event_rule.start_ec2.name
  arn       = aws_lambda_function.ec2_scheduler.arn
  input     = jsonencode({ action = "start" })
}

resource "aws_cloudwatch_event_target" "stop_target" {
  rule      = aws_cloudwatch_event_rule.stop_ec2.name
  arn       = aws_lambda_function.ec2_scheduler.arn
  input     = jsonencode({ action = "stop" })
}
# Lambda Permissions
resource "aws_lambda_permission" "start_permission" {
  statement_id  = "AllowStartEC2"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.ec2_scheduler.arn
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.start_ec2.arn
}

resource "aws_lambda_permission" "stop_permission" {
  statement_id  = "AllowStopEC2"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.ec2_scheduler.arn
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.stop_ec2.arn
}
