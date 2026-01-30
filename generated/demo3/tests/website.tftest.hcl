
test "storage_account_exists" {
  run = "../.."
  assert {
    condition     = output.storage_account != null
    error_message = "Storage account was not created."
  }
}
