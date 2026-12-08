# Unit tests with a mocked azurerm provider: no Azure credentials needed.
# Run: terraform init -backend=false && terraform test -test-directory=tests/unit

mock_provider "azurerm" {
  mock_resource "azurerm_service_plan" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app/providers/Microsoft.Web/serverFarms/asp-app"
    }
  }
}

variables {
  name                = "app"
  environment         = "test"
  location            = "canadacentral"
  resource_group_name = "rg-app"
}

run "linux_defaults" {
  command = plan

  variables {
    os_type = "Linux"
    linux_app_stack = {
      type           = "dotnet"
      dotnet_version = "8.0"
      docker         = { enabled = false }
    }
  }

  assert {
    condition     = length(azurerm_linux_web_app.main) == 1 && length(azurerm_windows_web_app.main) == 0
    error_message = "os_type Linux must create one Linux web app and no Windows web app."
  }

  assert {
    condition     = azurerm_service_plan.main[0].sku_name == "B1" && azurerm_service_plan.main[0].os_type == "Linux"
    error_message = "Default Linux service plan must be B1."
  }

  assert {
    condition     = azurerm_linux_web_app.main[0].https_only == true && azurerm_linux_web_app.main[0].public_network_access_enabled == false
    error_message = "Defaults must keep HTTPS only on and public network access off."
  }

  assert {
    condition     = length(azurerm_private_endpoint.pep) == 0 && length(azurerm_monitor_diagnostic_setting.web_app_diag) == 0 && length(azurerm_linux_web_app_slot.staging) == 0
    error_message = "Private endpoint, diagnostics and staging slot must be off by default."
  }

  assert {
    condition     = output.app_service_name == azurerm_linux_web_app.main[0].name
    error_message = "app_service_name must be the Linux web app name."
  }
}

run "windows_defaults" {
  command = plan

  variables {
    os_type = "Windows"
    windows_app_stack = {
      current_stack       = "dotnetcore"
      dotnet_core_version = "v4.0"
      docker              = { enabled = false }
    }
  }

  assert {
    condition     = length(azurerm_windows_web_app.main) == 1 && length(azurerm_linux_web_app.main) == 0
    error_message = "os_type Windows must create one Windows web app and no Linux web app."
  }

  assert {
    condition     = azurerm_service_plan.main[0].sku_name == "S1"
    error_message = "Default Windows service plan must be S1."
  }

  assert {
    condition     = azurerm_windows_web_app.main[0].https_only == true && azurerm_windows_web_app.main[0].public_network_access_enabled == false
    error_message = "Defaults must keep HTTPS only on and public network access off."
  }
}

run "disabled" {
  command = plan

  variables {
    os_type = "Linux"
    enable  = false
    linux_app_stack = {
      docker = { enabled = false }
    }
  }

  assert {
    condition     = length(azurerm_service_plan.main) == 0 && length(azurerm_linux_web_app.main) == 0
    error_message = "enable = false must create nothing."
  }

  assert {
    condition     = output.app_service_id == null && output.app_service_name == null
    error_message = "Outputs must be null when nothing is created."
  }
}

run "linux_requires_app_stack" {
  command = plan

  variables {
    os_type = "Linux"
  }

  expect_failures = [var.linux_app_stack]
}

run "windows_requires_app_stack" {
  command = plan

  variables {
    os_type = "Windows"
  }

  expect_failures = [var.windows_app_stack]
}
