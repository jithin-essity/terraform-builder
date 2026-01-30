---
applyTo: "**/*.tf"
description: Terraform template output format and conventions for terraform-builder (root templates)
---

# Terraform Builder Template Format (Root Templates)

This repository generates **root-level Terraform templates** (not reusable modules). Output must follow these conventions.

## Required file set
When generating a new project template, create a folder named after the project (e.g. `rubikpro/`) and generate these files:
- `providers.tf`
- `local.tf`
- `data.tf`
- `resource-group.tf`
- `storage.tf`

Do not add extra files unless the user explicitly requests them.

## Scalr block policy
- Root templates **may** include `terraform { cloud { ... } }` when requested.
- Workspace selection uses `terraform.workspace`.

## Provider conventions
- Use `azurerm` provider with:
  - `storage_use_azuread = true`
  - `use_cli = true`
  - `features {}`
- Pin `azurerm` provider version via `required_providers` (single version string is acceptable for templates).

## Locals conventions
- Define `locals` for:
  - `location` and `location_abbreviation`
  - `owner` list and `tags` map using `terraform.workspace`
  - `workspace` map with keys for `default`, `<project>-infra-dev`, `<project>-infra-test`, `<project>-infra-uat`, `<project>-infra-prod`
  - `environment`, `environmentvars`, `workspace_spec` derived from workspace map

## Resource group conventions
- Create a data/resource group named:
  - `rg-data-<environment>-<location_abbreviation>`
- Location comes from locals.
- Tags use `local.tags`.

## Data sources conventions
- Include `data "azurerm_client_config" "this" {}`
- Include a `data "azurerm_resource_group" "this" {}` for `rg-default-<environment>` when needed by the template.

## Storage module conventions
- Use a `module "storage_account"` block with `source` and `version` provided by the user.
- Pass:
  - `resource_group_name`, `location`, `environment`, `project`, `replication_type`, `public_network_access_enabled`
- Include `network_rules` object with `default_action`, `bypass`, `ip_rules`, `subnet_ids`.
- Never output secrets.

## Formatting
- Templates must be valid HCL and run through `terraform fmt` and should run `terraform validate` to find the issues. Incase of issues, it should fix it. Also write test cases to validate the generated terraform templates.

## Test cases
- Generate test files under a `tests/` folder inside the project folder with the following structure:
```
<project>/
├── tests
│   └── main.tftest.hcl
```
The `main.tftest.hcl` file should contain all test cases to validate the generated terraform templates, using the required `run` block format. The tests should cover various aspects of the generated templates, including resource creation, configuration correctness, and any other relevant validations.
- Use comments to explain non-obvious sections of code.
- Ensure test files are also formatted with `terraform fmt`.
- Run `terraform validate` on test files to ensure correctness.
- Run the tests to ensure they pass successfully.
