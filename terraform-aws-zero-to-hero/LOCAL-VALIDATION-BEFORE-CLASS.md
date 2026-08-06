# Local Validation Before Class

Use this sequence tonight before teaching.

## 1. Extract and enter the repository

```bash
unzip terraform-aws-zero-to-hero-full.zip
cd terraform-aws-zero-to-hero
bash scripts/make-scripts-executable.sh
bash scripts/preflight.sh
```

## 2. Validate Module 01

```bash
cd Module-01-EC2-Starting-Point/application
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

Review the plan before applying:

```bash
terraform apply
terraform output
curl "$(terraform output -raw website_url)"
```

Do not destroy Module 01 if you want to test the state migration into Module 02.

## 3. Create the Module 02 backend

Open another terminal:

```bash
cd Module-02-Remote-State-and-Locking/backend-bootstrap
terraform init
terraform plan
terraform apply
terraform output
```

Use the outputs to generate the backend configurations:

```bash
cd ../application
bash transition/generate-backend-configs.sh \
  STATE_BUCKET_NAME \
  DYNAMODB_TABLE_NAME \
  ap-south-1
```

Copy the Module 01 local state and migrate it:

```bash
bash transition/copy-local-state-from-module-01.sh
terraform init -backend-config=backend-migration.hcl -migrate-state
terraform state list
terraform plan
```

The plan should not create a second EC2 instance.

After the locking demonstration, use:

```bash
terraform init -backend-config=backend-modern.hcl -reconfigure
```

## 4. Validate the module refactor

```bash
cd ../../Module-03-Module-Refactoring/application
cp backend-configs/modern-s3-lock.hcl.example backend.hcl
```

Replace the bucket name, then:

```bash
terraform init -backend-config=backend.hcl -reconfigure
terraform plan
```

The plan should show moves such as:

```text
aws_instance.web
→ module.compute.aws_instance.web
```

It should not recreate the EC2 instance solely because it moved into a module.

## 5. Continue with the same backend

For Modules 04–09:

- Use the same state bucket.
- Use the same state key.
- Use the same AWS account and Region.
- Use the correct workspace.

Always run:

```bash
terraform state list
terraform workspace show
terraform plan
```

before applying.

## 6. Repository syntax validation

```bash
cd terraform-aws-zero-to-hero
bash scripts/validate-repository.sh
```

This requires internet access to download providers during `terraform init`.

## 7. Final cleanup

When validation is complete:

- Destroy workspace environments from Modules 05–09.
- Destroy the foundation/default environment.
- Destroy the mega project.
- Only then remove backend objects and the DynamoDB table.
- Verify the AWS Console and billing dashboard.
