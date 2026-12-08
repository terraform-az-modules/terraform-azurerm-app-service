# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v2.1.0] - 2026-12-08
### :bug: Bug Fixes
- [`a65d618`](https://github.com/terraform-az-modules/terraform-azurerm-app-service/commit/a65d61896117d33637a67cf520dedf8337d658a4) - raise azurerm floor to 4.31.0 and update example module pins *(PR [#49](https://github.com/terraform-az-modules/terraform-azurerm-app-service/pull/49) by [@tf-bot](https://github.com/tf-bot))*
  - :arrow_lower_right: *fixes issue [#48](https://github.com/terraform-az-modules/terraform-azurerm-app-service/issues/48) opened by [@tf-bot](https://github.com/tf-bot)*


## [1.0.1] - 2026-03-20

### Changes
- Add provider_meta for API usage tracking
- Add terraform tests and pre-commit CI workflow
- Add SECURITY.md, CONTRIBUTING.md, .releaserc.json
- Standardize pre-commit to antonbabenko v1.105.0
- Set provider: none in tf-checks for validate-only CI
- Bump required_version to >= 1.10.0
[v2.1.0]: https://github.com/terraform-az-modules/terraform-azurerm-app-service/compare/v2.0.0...v2.1.0
