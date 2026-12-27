# Remote state (S3 + DynamoDB locking). Disabled until the state bucket exists.
#
# 1. Run `terraform init` with this block commented out (state stays local),
#    then create the site resources with plan/apply.
# 2. Create the state bucket (enable versioning, keep it private) and a DynamoDB
#    table with a string partition key named "LockID". This configuration does
#    not create them.
# 3. Replace the placeholder names below and uncomment the block. Backend blocks
#    cannot use variables, so the values must be literal.
# 4. Run `terraform init -migrate-state` to move the local state to S3.
#
# On Terraform >= 1.10 you can use `use_lockfile = true` instead of
# `dynamodb_table` (deprecated there) and skip the DynamoDB table.
#
# terraform {
#   backend "s3" {
#     bucket         = "REPLACE-WITH-STATE-BUCKET"
#     key            = "project2/production/terraform.tfstate"
#     region         = "us-east-1"
#     dynamodb_table = "REPLACE-WITH-LOCK-TABLE"
#     encrypt        = true
#   }
# }
