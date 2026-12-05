# SecureHealth — AWS Data Protection, Encryption & Privacy Compliance

## Project Overview

SecureHealth is an AWS cloud security project designed to demonstrate data protection, encryption, secure access, sensitive data discovery, and privacy compliance controls in a simulated healthcare environment.

## Project Objectives

- Implement data classification and secure storage.
- Protect data at rest and in transit.
- Implement encryption and key management using AWS KMS.
- Secure credentials using AWS Secrets Manager.
- Protect APIs through usage plans and throttling.
- Discover sensitive data using Amazon Macie.
- Demonstrate threat detection using Amazon GuardDuty.
- Map security controls to GDPR, HIPAA, and PCI-DSS requirements.

## AWS Services Used

- Amazon S3
- AWS KMS
- AWS IAM
- IAM Access Analyzer
- AWS Lambda
- Amazon API Gateway
- AWS Secrets Manager
- AWS Systems Manager Parameter Store
- Amazon RDS
- Amazon VPC
- Application Load Balancer
- AWS Certificate Manager
- AWS CloudTrail
- Amazon Macie
- Amazon GuardDuty
- Amazon CloudWatch

## Repository Structure

| Directory | Description |
|---|---|
| 01-S3-Security | S3 bucket policies and data protection controls |
| 02-KMS-Encryption | Key policies and rotation configurations |
| 03-Network-and-API-Security | API Gateway, ALB, TLS, RDS and VPC configurations |
| 04-Secrets-Management | IAM policies and secrets management configurations |
| 05-Lambda | Python Lambda source code |
| 06-Macie-and-GuardDuty | Sensitive data discovery and threat detection configurations |
| 07-Testing | Security validation scripts and results |
| 08-Documentation | Supporting reports and architecture documentation |

## Prerequisites

- AWS account with appropriate permissions.
- AWS CLI version 2.
- Bash environment or AWS CloudShell.
- Python 3.12 for the Lambda function.
- AWS Region: eu-north-1 (Stockholm).

## Security Validation

Run the configuration validation script:

```bash
bash 07-Testing/security-validation.sh
```

The script retrieves existing security configurations without modifying AWS resources.

## Security Controls

- S3 Block Public Access.
- SSE-KMS and SSE-S3 encryption.
- Dedicated KMS keys for sensitive data.
- Automatic KMS key rotation.
- HTTPS enforcement.
- Least-privilege IAM policy design.
- Secrets management.
- API usage plans and throttling.
- Sensitive data discovery.
- Threat detection and audit logging.

## Project Limitations

- Only synthetic data was used.
- GuardDuty sample findings were used for demonstration.
- The ALB uses a self-signed certificate and a fixed response.
- API keys are used for usage tracking and throttling, not user authentication.
- Compliance mappings are educational and do not represent formal certification.
- The repository contains source code and exported configurations, not a complete automated deployment solution.
- The validation script requires existing AWS resources and appropriate permissions.

## Conclusion

SecureHealth demonstrates a layered approach to AWS data protection through preventive, detective, and auditing security controls.

## Project Information

- Program: Digital Egypt Pioneers Initiative (DEPI)
- Track: AWS Cloud Security
- Project: AWS Data Protection, Encryption & Privacy Compliance
- Year: 2026


## Publication and validation notes

Resource identifiers, account number, endpoints and selected identity metadata are redacted in this publication copy. JSON exports are evidence, not deployable templates. Set the six environment variables named in the validation script to your own resource IDs before running it; the script also assumes the original resource names. The archived results are redacted historical output, not a new test run. The Lambda is a fixed JSON response demo, not a patient database application. API Gateway export reports TLS_1_0; ALB TLS policy is separate. Secret rotation is configured, not proven successful. GuardDuty aggregate counts include demonstration findings and do not establish real incidents.
