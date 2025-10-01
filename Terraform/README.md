# Terraform learning 

- [Terraform learning](#terraform-learning)
  - [Intro to Terraform](#intro-to-terraform)
  - [How Terraform works](#how-terraform-works)
  - [What is Terraform? What is it used for?](#what-is-terraform-what-is-it-used-for)
  - [Why use Terraform? The benefits?](#why-use-terraform-the-benefits)
  - [Alternatives to Terraform](#alternatives-to-terraform)
  - [Who is using Terraform in the industry?](#who-is-using-terraform-in-the-industry)
  - [In IaC, what is orchestration? How does Terraform act as "orchestrator"?](#in-iac-what-is-orchestration-how-does-terraform-act-as-orchestrator)
  - [Best practice supplying AWS credentials to Terraform](#best-practice-supplying-aws-credentials-to-terraform)
  - [Why use Terraform for different environments (e.g. production, testing, etc)](#why-use-terraform-for-different-environments-eg-production-testing-etc)
  - [What is Configuration drift?](#what-is-configuration-drift)
  - [Task 1: Install Terraform](#task-1-install-terraform)
  - [Task 2: Setup environment variables to supply values of AWS access keys](#task-2-setup-environment-variables-to-supply-values-of-aws-access-keys)
  - [Terraform Code-along](#terraform-code-along)


## Intro to Terraform

## How Terraform works

![how-terraform-works.png](../images/how-terraform-works.png)


## What is Terraform? What is it used for?

* Orchestration tool
* Best for infrastructure provisioning
* Originally inspired by AWS CloudFormation
* See infrastructure as immutable (i.e. disposable)
    * Compare this to CM tools whihc usually see infrastructure as mutable/reusable
* Code in Hashicorp Configuration Language (HCL)
  * Aims to give a balance between human and machine-readability
  * HCL can be converted to JSON and vice versa

<br>

## Why use Terraform? The benefits?

* easy to use
* sort of open-source
  * since 2023, uses Business Source License (BSL)
  * some organisations have started using OpenTofu (an open-source drop-in)
* declarative
  * about the destination, not the journey
* cloud-agnostic - can use different cloud providers
  * to support a cloud provider, you need to first download the "provider" (plug-in) for that cloud provider
  * each cloud vendor maintains it's own "provider"
* expressive and extendible

<br>

## Alternatives to Terraform

* Pulumi (not declarative)
* AWS CloudFormation. GCP Deployment Manager, Azure Resource Manager (using ARM templates)
  * Cloud-specific products 

<br> 

## Who is using Terraform in the industry?

* Tech Companies and Startups:
  * Uber, Spotify, Airbnb, Coinbase
* Financial Institutions (regulated industry):
  * JPMorgan Chase, Goldman Sachs, Capital One
* Cloud Providers and SaaS Platforms:
  * AWS, Google Cloud, Salesforce
* Media and Entertainment:
  * The New York Times, Netflix
* Healthcare (regulated industry) and Life Sciences:
  * Philips, Cerner
* Telecommunications:
  * Verizon, T-Mobile
* Retail and E-Commerce:
  * Walmart, Target
* Gaming Industry:
  * Electronic Arts (EA), Riot Games (they make/run League of Legends)
* Government and Public Sector:
  * UK Government Digital Service (GDS), NASA
* Consulting and Cloud Services:
  * Accenture, Deloitte
* Education and Research Institutions:
  * Harvard University, MIT

<br>

## In IaC, what is orchestration? How does Terraform act as "orchestrator"?

what is orchestration?
* process of automating and managing the entire lifecycle of infrastructer resource

How does Terraform act as "orchestrator"?
* takes care of order in which to create/modify/destroy

<br>

## Best practice supplying AWS credentials to Terraform

Looks for credentials in this order:

1. Environment variables: AWS_ACCESS_KEY and AWS_SECRET_ACCESS_KEY (okay if for local use and if restricted to your user)
2. Terraform variables - should never do this because we NEVER hard-code credentials
3. AWS CLI when you run `aws config`
4. If using Terraform on EC2 instance, we can give an IAM role **(absolutley best practice)**

<br>

How should AWS credentials never be passed to Terraform?

* **NEVER** hard-code them - and they can never end up on a public Git repo

## Why use Terraform for different environments (e.g. production, testing, etc)

Examples

* Testing env
  * Easily/quickly spin up infrastructure for testing purposes that mirrors production, easily/quickly bring it down at COB
* Consistency between environments, reducing bugs caused by environment discrepancies 

## What is Configuration drift?

![config-drift.png](../images/config-drift.png)

## Task 1: Install Terraform

**Step 1: Download Terraform**

1. Visit the official Terraform download page.
2. Choose your OS (terraform_X.Y.Z_windows_amd64.zip).
3. Download and unzip the file. Inside you’ll find a single binary called terraform.exe.

**Step 2: Create a Logical Location for CLI Tools**

We’ll create a folder to keep Terraform (and future tools).

1. Navigate to C:\ drive.
2. Create a folder called my-cmd-line-tools.

So the path is `C:\my-cmd-line-tools`

3. Copy the terraform.exe file into this folder.

Final location `C:\my-cmd-line-tools\terraform.exe`

**Step 3: Add Terraform to PATH**

To run Terraform commands from anywhere, we need to add it to the PATH environment variables.

1. Press Win + R, type sysdm.cpl, and hit Enter.
2. Go to the Advanced tab → click Environment Variables.
3. Under System variables, find and select Path, then click Edit.
4. Click New and enter the folder path:
`C:\my-cmd-line-tools`
5. Save and close all windows.

**Step 4: Verify Terraform Installation**

1. Open a new Git Bash or Command Prompt (important: restart it so PATH updates).
2. Run: `terraform --version`
You should see output similar to:

    ```
    Terraform v1.6.4
    on windows_amd64
    ```
That confirms Terraform is installed globally and accessible.

**Step 5: Install VS Code Extension for Terraform**

1. Open VS Code.
2. Go to the Extensions marketplace (Ctrl+Shift+X).
3. Search for Terraform (official one by HashiCorp).
4. Click Install.

You should now get syntax highlighting, IntelliSense, and linting support for Terraform files.

## Task 2: Setup environment variables to supply values of AWS access keys

**Step 1: Get AWS Keys**

1. Open the CSV file you downloaded from AWS.
2. Note the values for:

* Access key ID
* Secret access key

Keep this file safe and do not share your keys.

**Step 2: Set Environment Variables**

1. Open Git Bash.
2. Run the following commands:

    ```
    nano ~/.bashrc
    ```

    Add:

    ```
    export AWS_ACCESS_KEY_ID=YOUR_ACCESS_KEY
    export AWS_SECRET_ACCESS_KEY=YOUR_SECRET_KEY
    ```

    Save, then reload:

    ```
    source ~/.bashrc
    ```

3. Press Win + R, type sysdm.cpl, and press Enter.
4. Go to Advanced → Environment Variables.
5. Under User variables, click New and add:
   ```
    Name: AWS_ACCESS_KEY_ID
    Value: YOUR_ACCESS_KEY
    ```
    Then another one:
    ```
    Name: AWS_SECRET_ACCESS_KEY
    Value: YOUR_SECRET_KEY
    ```
6. Log out/in or restart Git Bash so changes apply.

**Step 4: Reload & Test**

Since environment variables are loaded when a terminal starts, you need a new terminal:

1. Close any Git Bash or Command Prompt windows.
2. Open a new Git Bash.
3. Run these commands to check:

    ```
    printenv AWS_ACCESS_KEY_ID
    printenv AWS_SECRET_ACCESS_KEY
    ```

You should see your Access Key ID and Secret Key printed back.

## Terraform Code-along

1. Check terraform is installed with `terraform --version`.
   
2. Make sure the official Hashicorp terraform extension is installed in VSCode.
   
3. Check that your environment variables are permanent with `printenv`.

4. Create a `main.tf` file that will be responsible for creating an EC2 instance. 
   
5. Create a second file called `variable.tf` that will store all the sensitive information about our instance.

6. Create a third file called `security-group.tf` that will be responsible for our security group settings.

7. Write code in the 3 files with information about the instance. They should look like this:

    `main.tf`

    ```
    # create an ec2 instance

    # provide cloud provider name
    provider "aws" {
        # where to create - which region
        region = var.aws_region
    }

    # specify resource to create ec2 instance
    resource "aws_instance" "test_instance" {
    
        # which ami ID (hidden via variable.tf)
        ami = var.app_ami_id
    
        # which type of instance
        instance_type = var.instance_type
    
        # add a public ip to this instance
        associate_public_ip_address = var.associate_public_ip

        # attach EC2 key pair
        key_name = var.key_name

        vpc_security_group_ids = [
        aws_security_group.app_sg.id
        ]

        # name the instance
        tags = {
            Name = var.instance_name
        }
    }
    ```

    `variable.tf`

    ```
    variable "app_ami_id" {
    description = "AMI ID for the EC2 instance"
    default     = "ami-0c1c30571d2dae5c9"
    }

    variable "aws_region" {
    description = "AWS region to deploy resources"
    default     = "eu-west-1"
    }

    variable "instance_type" {
    description = "EC2 instance type"
    default     = "t3.micro"
    }

    variable "instance_name" {
    description = "EC2 instance Name tag"
    default     = "tech511-saif-terraform-app"
    }

    variable "associate_public_ip" {
    description = "Whether to associate a public IP with the instance"
    type        = bool
    default     = true
    }

    variable "my_ip" {
    description = "Your local machine public IP in CIDR format"
    default     = "86.177.125.204/32"
    }

    variable "key_name" {
    description = "The name of the existing EC2 key pair to attach"
    default     = "tech511-saif-aws"
    }

    variable "vpc_id" {
    description = "VPC ID where the instance and security group will be created"
    default     = "vpc-0af9782203341a7ef"
    }
    ```

    `security-group.tf`

    ```  
    resource "aws_security_group" "app_sg" {
      name        = "tech511-saif-tf-allow-port-22-3000-80"
      description = "Allow SSH, HTTP, and App port access"
      vpc_id      = var.vpc_id
      
      ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = [var.my_ip]
        description = "Allow SSH from my IP"
      }
    }  
    ```

8. cd into your Infrastructure-as-code folder and then initialise terraform. This will also download any providers present in the code:

    ```
    terraform init
    ```

9.  To launch the instance we first run:

    ```
    terraform plan
    ```

10. To apply the plan run:

    ```
    terraform apply
    ```

11. If we want to make any changes to the instance, we adjust the files in VSCode and then run `terraform plan` and `terraform apply` to update.

12. To delete the instance we run:

    ```
    terraform destroy
    ```
