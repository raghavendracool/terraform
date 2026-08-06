output "alarm_name" {
  value = try(aws_cloudwatch_metric_alarm.cpu_high[0].alarm_name, null)
}
