# Intro to Iac

## What problem needs solving

* We are still manually "provisioning" the servers

What do we mean by "provisioning"?
* The process of setting up and configuring servers

<br>

## What have we automated so far?

* VMs
  * Create of VMs? No
  * Create of the infrastructure they live (e.g. VNet)? No
  * Setup & configuring of software of VMs? Yes, how?
    * Bash scripts
    * User data
    * AMIs

## Solving problem

Infrastructure as Code (IaC) can do the provisioning of:
* infrastructure itself (servers)
* configure the servers i.e. installing software & confugiring settings

### What is Iac?

* A way to manage and provision computers through machine-readable definition of the infrastructure 
* Usually you codify WHAT you want (declarative, you define the desired state/outcome), not HOW to do (imperative)

<br>

### Benefits of IaC

* Speed + simplicity
  * Reduce the time to deploy your infrastructure 
  * You simply describe the end state, and the tool works out the rest
* Consistency & accuracy
    * Avoid human trying create/maintain the same infrastructure
* Version control
  * Keep track of version of infrastructure
* Scalability
  * Easy to scale or duplicate the infrastructure (including for different environments)

<br>

### When/where to use IaC

* Use good judgement - will automating your infrastructure be worth the investment in time

### Tools available for IaC / Types of IaC tools

Two types of IaC tools:
1. Configuration management tools - best for installing/configuring software
   
   Examples:
   * Chef
   * Puppet
   * Ansible

2. Orchestration tools - best for managing infrastructure e.g. VMs, SGs, routing 
   
    Examples:
    * CloudFormation (AWS)
    * Terraform
    * ARM/Bicep
    * Ansible (can do this, but best for configuration management)
