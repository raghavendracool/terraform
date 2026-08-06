# Mega-Project Transition

The same state is used.

Expected changes:

- Existing VPC, Internet Gateway, and route table stay.
- Existing public subnet address moves to `module.network.aws_subnet.public["0"]`.
- A second public subnet is created.
- Standalone EC2 and its Security Group are destroyed.
- ALB, Target Group, Listener, Launch Template, Auto Scaling Group, and scaling policy are created.
- Existing application and additional S3 buckets remain.
