# Cleanup Checklist

- [ ] Correct Terraform workspace selected
- [ ] `terraform destroy` completed
- [ ] EC2 instances terminated
- [ ] Auto Scaling Groups deleted
- [ ] Load Balancers deleted
- [ ] EBS volumes removed
- [ ] S3 lab buckets emptied/deleted
- [ ] DynamoDB lock table deleted only after state migration
- [ ] VPC resources deleted
- [ ] CloudWatch alarms deleted
- [ ] Test IAM roles removed
- [ ] No local state or backend files committed
- [ ] AWS Cost Explorer or billing dashboard reviewed
