# Submission

Fork URL: <!-- paste the URL of your fork here -->

## Files to commit

- [ ] `terraform/` with your root module and `modules/network/`

## Questions

Answer in your own words. Where a question asks for output, paste it in a code block.

### Q1. Paste the plan for adding the `qa` environment. How many resources, which addresses? Then paste the plan for removing it again. Why is `for_each` over a map safer than `count` for this?

**Your answer:**

As I could not find it in my vs code terminal I'll just write down the results:

Adding qa plans 9 resources, all under module.network["qa"]: the VPC, the internet gateway, 2 public subnets, 2 private subnets, the public route table and 2 public route table associations. Removing qa again plans 9 to destroy, the same addresses and nothing else.

for_each over a map is safer than count because each environment has its own name as the key, so removing qa only affects qa, while with count the environments are numbered by position and removing one shifts the others, which would make Terraform change or recreate networks I did not touch.

### Q2. You first wrote `count` for the subnets and then removed the first availability zone. What did the plan want to do to the other subnets, and why? How does `for_each` avoid it?

**Your answer:**

With count the subnets are numbered 0, 1, 2, so when I removed the first zone, everything moved down one number and with that, Terraform wanted to destroy and recreate the other subnets as well, even though I did not change them. With for_each every subnet has its zone name as its key, so removing one zone only removes that subnet and the others stay as they are.

### Q3. Paste the output of `./verify.sh`. It must end with **ALL CHECKS PASSED**.

**Your answer:**

```
== The module ==
PASS  terraform/modules/network has main.tf, variables.tf and outputs.tf
PASS  variable name has a type and a description
PASS  variable cidr has a type and a description
PASS  variable az_count has a type and a description
PASS  variable enable_nat has a type and a description
PASS  validation blocks on name, cidr and az_count (at least 3)
PASS  enable_nat defaults to false
PASS  subnets use for_each (not count) and cidrsubnet()
PASS  the NAT gateway is conditional (count = var.enable_nat ...)
PASS  outputs: vpc_id, public_subnet_ids and private_subnet_ids
== The root configuration ==
PASS  the module is called once, with for_each over var.environments
PASS  terraform fmt -check is clean
PASS  terraform validate passes
PASS  a CIDR outside /16-/20 is rejected by your validation (try /8)
PASS  no state file, .terraform/ or tfvars committed
PASS  no AWS keys in the repository
== The networks in AWS ==
Your handle (from your IAM user name): mark
PASS  exactly two VPCs, for dev and staging (qa was added and removed again)
PASS  dev is 10.10.0.0/16 and staging is 10.20.0.0/16
PASS  dev: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  dev: the public subnets route to the internet gateway, the private ones do not
PASS  staging: 2 public and 2 private subnets in 2 availability zones, all /24 inside the VPC
PASS  staging: the public subnets route to the internet gateway, the private ones do not
PASS  no NAT Gateway exists (enable_nat is off)
== Terraform state ==
PASS  the state tracks both environments, and only those
PASS  terraform plan finds nothing to change

ALL CHECKS PASSED (25/25)
```

### Q4. **Tear down.** Paste the output of `./verify-teardown.sh`. It must end with **TEARDOWN VERIFIED**.

**Your answer:**

```
Checking account 686699774218, region us-east-1
Your handle: mark
PASS  no VPC tagged lab=terraform-vpc-module and student=mark
PASS  no NAT Gateway tagged lab=terraform-vpc-module and student=mark (they bill every hour)
PASS  no Elastic IP tagged lab=terraform-vpc-module and student=mark
PASS  no internet gateway tagged lab=terraform-vpc-module and student=mark
PASS  no subnet tagged lab=terraform-vpc-module and student=mark
PASS  no state file left in terraform/

TEARDOWN VERIFIED (6/6) in account 686699774218
```
