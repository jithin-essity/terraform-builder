[CmdletBinding()]
param(
  [Parameter(Mandatory=$true)]
  [string]$Project,

  [Parameter(Mandatory=$true)]
  [ValidateSet('dev','test','uat','prod','default')]
  [string]$Environment,

  [Parameter(Mandatory=$true)]
  [string]$OutDir,

  [string]$Organization = "env-v0oti5hl1esud4iok",
  [string]$Hostname = "essity.scalr.io",
  [string]$AzurermVersion = "4.20.0",

  [string]$Location = "westeurope",
  [string]$LocationAbbreviation = "weu",
  [string]$OwnerEmail = "owner@example.com",

  [string]$SubscriptionDefault = "00000000-0000-0000-0000-000000000000",
  [string]$SubscriptionDev     = "00000000-0000-0000-0000-000000000000",
  [string]$SubscriptionTest    = "00000000-0000-0000-0000-000000000000",
  [string]$SubscriptionUat     = "00000000-0000-0000-0000-000000000000",
  [string]$SubscriptionProd    = "00000000-0000-0000-0000-000000000000",

  [string]$StorageModuleSource  = "essity.scalr.io/essity-azure/storage-account/azure",
  [string]$StorageModuleVersion = "1.0.11",
  [ValidateSet('LRS','GRS','RAGRS','ZRS','GZRS','RAGZRS')]
  [string]$ReplicationType = "LRS",
  [bool]$PublicNetworkAccessEnabled = $true,
  [ValidateSet('Deny','Allow')]
  [string]$NetworkDefaultAction = "Deny"
)

$ErrorActionPreference = 'Stop'

function Replace-Tokens {
  param(
    [Parameter(Mandatory=$true)][string]$Content,
    [Parameter(Mandatory=$true)][hashtable]$Tokens
  )

  foreach ($k in $Tokens.Keys) {
    $pattern = "\{\{${k}\}\}"  # {{token}}
    $Content = [regex]::Replace($Content, $pattern, [string]$Tokens[$k])
  }

  return $Content
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$templateDir = Join-Path $PSScriptRoot 'templates'

if (-not (Test-Path -LiteralPath $templateDir)) {
  throw "Template directory not found: $templateDir"
}

$target = Join-Path $OutDir $Project
New-Item -ItemType Directory -Path $target -Force | Out-Null

$tokens = @{
  project = $Project
  environment = $Environment
  organization = $Organization
  hostname = $Hostname
  azurerm_version = $AzurermVersion
  location = $Location
  location_abbreviation = $LocationAbbreviation
  owner_email = $OwnerEmail
  subscription_default = $SubscriptionDefault
  subscription_dev = $SubscriptionDev
  subscription_test = $SubscriptionTest
  subscription_uat = $SubscriptionUat
  subscription_prod = $SubscriptionProd
  storage_module_source = $StorageModuleSource
  storage_module_version = $StorageModuleVersion
  replication_type = $ReplicationType
  public_network_access_enabled = ($PublicNetworkAccessEnabled.ToString().ToLowerInvariant())
  network_default_action = $NetworkDefaultAction
}

Get-ChildItem -LiteralPath $templateDir -Filter '*.tmpl' | ForEach-Object {
  $outName = $_.BaseName  # e.g. providers.tf from providers.tf.tmpl
  $outPath = Join-Path $target $outName

  $raw = Get-Content -LiteralPath $_.FullName -Raw
  $rendered = Replace-Tokens -Content $raw -Tokens $tokens
  Set-Content -LiteralPath $outPath -Value $rendered -NoNewline
}

Write-Host "Generated module at: $target"
