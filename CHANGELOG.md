# Changelog

All notable changes to this project will be documented in this file.

## [1.5.3](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.5.2...v1.5.3) (2026-12-01)


### Bug Fixes

* parse SSM dotenv values past the first equals ([#1](https://github.com/zahornyak/terraform-aws-ecs-service/issues/1)) ([df07421](https://github.com/zahornyak/terraform-aws-ecs-service/commit/df07421fba7120a2f3d2a90a539048acca9f4dc3))

## [1.5.2](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.5.1...v1.5.2) (2026-12-01)


### Bug Fixes

* update ECS service configuration for capacity providers ([763a3c4](https://github.com/zahornyak/terraform-aws-ecs-service/commit/763a3c4d32bd64b3d68685eccbf0fb2756b156ca))

## [1.5.1](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.5.0...v1.5.1) (2026-11-04)


### Bug Fixes

* update IAM policy resource references for Secrets Manager ([f5b73e1](https://github.com/zahornyak/terraform-aws-ecs-service/commit/f5b73e1509ea4101ee758bd18d90610293c636b8))

## [1.5.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.4.0...v1.5.0) (2026-11-04)


### Features

* add support for Secrets Manager secrets in ECS module ([018a7bc](https://github.com/zahornyak/terraform-aws-ecs-service/commit/018a7bca3608f7a4cc52544c232ebfb98fc1d23e))

## [1.4.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.3.0...v1.4.0) (2026-09-09)


### Features

* enhance documentation and functionality for Fargate scratch volumes ([75b9566](https://github.com/zahornyak/terraform-aws-ecs-service/commit/75b9566146551ff39a94083142392f97a0abeba4))

## [1.3.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.2.1...v1.3.0) (2026-09-09)


### Features

* add documentation for ECS service module ([254a3eb](https://github.com/zahornyak/terraform-aws-ecs-service/commit/254a3eba9fa69975149493eb42d652738408e137))

## [1.2.1](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.2.0...v1.2.1) (2026-09-09)


### Bug Fixes

* add failure_threshold to health_check_custom_config ([9be2e2b](https://github.com/zahornyak/terraform-aws-ecs-service/commit/9be2e2bb5eb98f7d9a946b293e64534076272785))

## [1.2.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.1.0...v1.2.0) (2026-09-09)


### Features

* enhance container definition with additional parameters ([ae81d6d](https://github.com/zahornyak/terraform-aws-ecs-service/commit/ae81d6d1f7071cf95bc84db309b95d37ba2a7411))

## [1.1.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.0.1...v1.1.0) (2025-12-31)


### Features

* **efs:** add support for multiple EFS volume mounts ([7f4ca18](https://github.com/zahornyak/terraform-aws-ecs-service/commit/7f4ca18d9e6f65ec424f376a353715e71efb609f))

## [1.0.1](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v1.0.0...v1.0.1) (2025-12-26)


### Bug Fixes

* fix ssl creation ([147dc9e](https://github.com/zahornyak/terraform-aws-ecs-service/commit/147dc9e08a196cb3c6263f529c01e4b031d4a53e))

## [1.0.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.4.3...v1.0.0) (2025-12-12)


### ⚠ BREAKING CHANGES

* task_role_policy_arns and task_exec_role_policy_arns
replaced with task_role_policy_json and task_exec_role_policy_json.
Now accepts policy JSON from data.aws_iam_policy_document instead of ARNs.

### Bug Fixes

* use inline policies with JSON instead of policy ARN attachments ([8bce716](https://github.com/zahornyak/terraform-aws-ecs-service/commit/8bce7164d32611a598495a6917f2dbfb68df94d0))

## [0.4.3](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.4.2...v0.4.3) (2025-12-08)


### Bug Fixes

* simplify IAM role policies by merging directly in module configuration ([1792ea6](https://github.com/zahornyak/terraform-aws-ecs-service/commit/1792ea6d9cad1622765215f396a0760816e7e3c9))

## [0.4.2](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.4.1...v0.4.2) (2025-12-08)


### Bug Fixes

* set use_name_prefix=false and move policies to locals for IAM v6.0 compatibility ([bd1a6f1](https://github.com/zahornyak/terraform-aws-ecs-service/commit/bd1a6f1ad7cb38cb3521cf347106b6c75d0bc3c8))

## [0.4.1](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.4.0...v0.4.1) (2025-12-08)


### Bug Fixes

* resolve count argument error by upgrading to IAM module v6.0 ([a9763e2](https://github.com/zahornyak/terraform-aws-ecs-service/commit/a9763e293622f4b11cee8c93beac02eaeb661812))

## [0.4.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.3.4...v0.4.0) (2025-12-08)


### Features

* update ECS task role policy ARNs count ([86c724a](https://github.com/zahornyak/terraform-aws-ecs-service/commit/86c724a162a42d1736098cea25ff07038850cd5c))

## [0.3.4](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.3.3...v0.3.4) (2025-09-22)


### Bug Fixes

* bump env_variables module version ([f65520f](https://github.com/zahornyak/terraform-aws-ecs-service/commit/f65520f26f2a1945e0db127fe24577bbfd5f4584))

## [0.3.3](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.3.2...v0.3.3) (2025-07-01)


### Bug Fixes

* add container command ([975d033](https://github.com/zahornyak/terraform-aws-ecs-service/commit/975d03321d17361f82eae0fd5f3e0a0ee0f876f7))

## [0.3.2](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.3.1...v0.3.2) (2025-04-23)


### Bug Fixes

* add lb listener conditions(fix route53 record creation) ([928b794](https://github.com/zahornyak/terraform-aws-ecs-service/commit/928b79409c295e17b5176d6c5efec19dff67b42f))

## [0.3.1](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.3.0...v0.3.1) (2025-04-23)


### Bug Fixes

* add lb listener conditions(cleanup) ([1b32767](https://github.com/zahornyak/terraform-aws-ecs-service/commit/1b32767d9effa19b3d3bd6509be192740c71acf9))

## [0.3.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.2.1...v0.3.0) (2025-04-23)


### Features

* add lb listener conditions ([82f0b03](https://github.com/zahornyak/terraform-aws-ecs-service/commit/82f0b03495a5577bb770cd91e809f3693f014b41))

## [0.2.1](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.2.0...v0.2.1) (2024-10-14)


### Bug Fixes

* add external dns ([f131ca7](https://github.com/zahornyak/terraform-aws-ecs-service/commit/f131ca76ff9a040c06e5e12d3c113e2c4ec09685))

## [0.2.0](https://github.com/zahornyak/terraform-aws-ecs-service/compare/v0.1.26...v0.2.0) (2024-05-21)


### Features

* add ci ([1329dad](https://github.com/zahornyak/terraform-aws-ecs-service/commit/1329dadda793a4bfe5fa01c9c09deb351cbec26e))


### Bug Fixes

* add github token ([96e41d1](https://github.com/zahornyak/terraform-aws-ecs-service/commit/96e41d1f9a8d1d45090402d5fef3a79e2ebb1d97))
* add github token ([a5d1524](https://github.com/zahornyak/terraform-aws-ecs-service/commit/a5d15247f9124244afc1eb6eeae2de27c59e2781))
* add releasrc file ([1d01422](https://github.com/zahornyak/terraform-aws-ecs-service/commit/1d01422727c4bf62856e202a598f098ec0ee5c44))
* fix github token ([866c359](https://github.com/zahornyak/terraform-aws-ecs-service/commit/866c359bee50bc90f2a772f5f0ec4d6fc001634c))
* fix github token ([d864cdc](https://github.com/zahornyak/terraform-aws-ecs-service/commit/d864cdcbc55ff6d395cbcee059642189784203f1))
