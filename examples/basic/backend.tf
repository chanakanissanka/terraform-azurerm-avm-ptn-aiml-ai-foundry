terraform {
  backend "azurerm" {
    # All non-secret values (resource_group_name, storage_account_name,
    # container_name, key) are passed via `-backend-config` flags at init time.
    # Auth uses the OIDC-issued Azure AD token from the GitHub Actions runner.
    use_azuread_auth = true
  }
}
