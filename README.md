***AWS Data Compliance Sandbox (Terraform via Floci)***

**Project Overview** 
*This project is an Infrastructure-as-Code (IaC) sandbox designed to simulate three different enterprise data compliance environments: Commercial/Proprietary, Financial and Healthcare (HIPAA). The goal was to build and enforce security baselines—such as least-privilege access, public access blocks, and audit logging—without incurring real AWS costs as well as demonstrating security best practices. This could be the cost optimization pillar! I'm already thinking like a Solutions Architect.*

**Architecture & Use Cases**
The project is divided into three isolated environments:

* Business Data (/basicdata): Simulates proprietary corporate data with general compliance requirements. Uses S3 Bucket with strict access including Block Public Access to prevent data leaks/accidental exposure

* Financial Data (/financialdata): Simulates financial records. Includes S3 buckets alongside AWS CloudTrail configured to log data events to a dedicated, secure log bucket for audit compliance.

* Healthcare Data (/medicaldata): Simulates HIPAA-relevant ePHI data. Uses only AWS HIPAA-eligible services, enforcing S3 Block Public Access and noting where encryption-at-rest (KMS) would be applied in production.

**Tools Utilized**
* Terraform: For provisioning and managing all infrastructure.

* Floci (LocalStack alternative): A local AWS emulator used to test the infrastructure safely and for free.

* AWS CLI: Used to verify resource creation and test access controls.

* Hyperbutler: Docker-compatible engine used to run Floci on Windows.

**Security Controls Implemented** 
* S3 Block Public Access: Enabled across all buckets to prevent accidental exposure and unauthorized activity

* Dedicated Log Buckets: CloudTrail logs are sent to a separate S3 bucket, preventing attackers and intruders from editing audit logs

**Infrastructure as Code**

All configurations are on latest Floci, Hyperbutler and Terraform versions and will be reproducible

**Running locally** 

Note: Project is designed to run against a local Floci emulator on port 4566).

* Start Floci: docker run -d -p 4566:4566 --name floci floci/floci:latest

* *Navigate to a folder*
>cd PathtoDataFolder

* *Initialize and apply Terraform*

>terraform init

* Check resource changes 
>terraform plan

* Apply resource changes 
>terraform apply

* Verify the mock files uploaded using the AWS CLI: 
>aws --endpoint-url=http://localhost:4566 s3 ls s3://bucket-name

**What I learned**
* Docker is dependent on WSL and is quite large and may crash systems 
* Docker has substantial background processes that may ruin a user's graduation speech by hogging resources 
* Hyperbutler is significantly smaller, faster and uses less resources than Docker 
* Floci is simpler to run than LocalStack LocalStack requires accounts as of April 2026

**Limitations** 
* IAM Limitations: Floci can't enforce IAM policies locally, so IAM configurations were written to AWS access best practices but can't be fully vetted in this sandbox.

* Compliance & Cost: S3 Standard storage was used for simplicity as I'm getting my feet wet in Terraform, but in a real enterprise environment, I'd implement S3 Intelligent-Tiering to optimize costs for infrequently accessed compliance data.

**Future Scope**
* Video Demonstration 
* Demo site mimicing S3 Bucket structure 
* Have Artificial Intelligence agents run penetration tests?
