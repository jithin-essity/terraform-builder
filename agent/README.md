# terraform-builder custom Copilot agent

This folder provides a small, deterministic template generator that outputs Terraform files in the **same style/shape as** `example-module/`.

## What it generates

For a given project name + environment, it generates a folder containing:
- `providers.tf`
- `local.tf`
- `data.tf`
- `resource-group.tf`
- `storage.tf`

These templates are based on `example-module/*` and tokenized with `{{...}}` placeholders.

## Generate a new template

From repo root:

```powershell
.\agent\generate-module.ps1 -Project rubikpro -Environment dev -OutDir .\generated
```

### Common overrides

```powershell
.\agent\generate-module.ps1 `
  -Project rubikpro `
  -Environment dev `
  -OutDir .\generated `
  -Organization env-v0oti5hl1esud4iok `
  -Hostname essity.scalr.io `
  -AzurermVersion 4.20.0 `
  -Location westeurope `
  -LocationAbbreviation weu `
  -OwnerEmail vamsi.kasturi@essity.com
```

## Edit the output format

Update the template files under `agent/templates/*.tmpl` (they map 1:1 to output files).

## Hooking into Copilot

Use `/.github/prompts/terraform.builder-from-example.prompt.md` as the single code-creator prompt.
It is aligned to `/.github/instructions/terraform.template-format.instructions.md` and can either:
1) Generate the Terraform files directly, or
2) Tell you exactly which `agent/generate-module.ps1` command to run for deterministic output.
