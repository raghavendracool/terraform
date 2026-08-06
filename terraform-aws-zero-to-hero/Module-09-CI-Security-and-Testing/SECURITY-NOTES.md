# Security Notes

The learning application deliberately exposes HTTP port 80 and assigns a public IPv4 address. Security scanners may report these decisions.

For production:

- Use HTTPS with ACM.
- Place EC2 instances in private subnets.
- Use NAT, VPC endpoints, or a prebuilt AMI.
- Add WAF.
- Restrict egress.
- Centralize logs.
- Use least-privilege pipeline roles.
