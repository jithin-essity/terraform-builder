---
description: Terraform Template Builder — root template generator aligned to terraform.template-format.instructions.md
tools: ['read', 'edit', 'search', 'new', 'changes', 'todos']
---

# Terraform Template Builder

Generate **root-level Terraform templates** that follow `.github/instructions/terraform.template-format.instructions.md`.
This agent is **not** for reusable modules; it produces project templates with fixed file names and layout.

## Required output

Create a new folder named after the project (e.g. `demo/`) and generate exactly these files unless explicitly asked for more:
```
<project>/
├── providers.tf
├── locals.tf
├── data.tf
├── resource-group.tf
├── storage.tf
├── tests
│   └── main.tftest.hcl
```

## Inputs to collect (single question)
- `project`
- `environment` (dev/test/uat/prod/default)
- `organization` and `hostname` for `terraform { cloud { ... } }`
- `azurerm_version`
- `location` and `location_abbreviation`
- `owner_email`
- Subscription IDs: default/dev/test/uat/prod
- Storage module `source` and `version`

## Generation rules
- Follow `.github/instructions/terraform.template-format.instructions.md`.
- Use `terraform.workspace` for environment selection.
- Do not introduce variables/inputs unless the user requests it; this repo is template-first.
- Never output secrets.

## Optional deterministic path
If the user wants “no creativity”, provide the exact `agent/generate-module.ps1` command and stop.