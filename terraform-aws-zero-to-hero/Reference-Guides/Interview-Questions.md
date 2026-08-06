# Terraform Interview Questions

1. Why is Terraform declarative?
2. How does Terraform differ from Ansible?
3. What happens during `terraform init`?
4. What is the purpose of `.terraform.lock.hcl`?
5. What is stored in state?
6. Why is state sensitive?
7. Why use a remote backend?
8. What problem does locking solve?
9. Why is DynamoDB locking now a legacy design?
10. What is S3 native state locking?
11. What is the difference between a resource and data source?
12. What creates an implicit dependency?
13. When should `depends_on` be used?
14. What is a root module?
15. What is a child module?
16. Why use a `moved` block?
17. What is the difference between `count` and `for_each`?
18. What is a dynamic block?
19. What are CLI workspaces?
20. Why are workspaces not the only production isolation strategy?
21. What does `terraform import` do?
22. What does `terraform state rm` do?
23. What is the modern replacement for taint?
24. What is refresh-only mode?
25. What is infrastructure drift?
26. What causes drift?
27. What do detailed exit codes mean?
28. Why does exit code 2 not automatically prove drift?
29. How do you restore an unauthorized AWS change?
30. How do you accept an approved AWS change?
31. What happens when a managed EC2 instance is manually deleted?
32. Why should scheduled drift jobs not auto-apply?
33. Why should provisioners be avoided?
34. Can a sensitive variable still appear in state?
35. How do TFLint, Checkov, and tfsec differ?
36. What does `terraform test` do?
37. Why use GitHub OIDC for AWS?
38. Why separate plan and apply?
39. How do you troubleshoot a state lock?
40. How would you design a production Terraform repository?
