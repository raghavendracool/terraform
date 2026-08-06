moved {
  from = aws_security_group.web
  to   = module.compute.aws_security_group.web
}

moved {
  from = aws_instance.web
  to   = module.compute.aws_instance.web
}
