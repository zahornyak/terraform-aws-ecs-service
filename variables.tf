variable "service_name" {
  description = "Name of the service."
  type        = string
}

variable "service_cpu" {
  description = "CPU amount for the service."
  type        = number
}

variable "service_memory" {
  description = "Memory amount for the service."
  type        = number
}

variable "container_definitions" {
  type        = any
  default     = {}
  description = "Custom container definitions. Supports cloudposse/ecs-container-definition inputs (e.g. entrypoint, linux_parameters, ulimits, readonly_root_filesystem) plus module helpers such as containerPort, ssm_secrets, secrets_manager_secrets, and connect_to_lb."
}

variable "requires_compatibilities" {
  type        = list(string)
  default     = ["FARGATE"]
  description = "Compatibilities for ECS task. Available: 'FARGATE', 'FARGATE_SPOT', 'EC2' etc."
}

variable "network_mode" {
  description = "Network mode for task. For example 'awsvpc' or 'bridge' etc."
  default     = "awsvpc"
  type        = string
}

variable "environment" {
  description = "Environment name. For example 'production'"
  type        = string
}

variable "desired_count" {
  description = "Desired count for service."
  type        = number
  default     = null
}

variable "cluster_name" {
  description = "Name of the ECS Cluster."
  type        = string
}

variable "launch_type" {
  description = "Launch type for service: 'FARGATE', 'EC2' etc. Ignored (unset on the service) when capacity_provider_strategy is set; AWS rejects both."
  type        = string
  default     = "FARGATE"
}

variable "force_new_deployment" {
  description = "Enable ECS force new deployment. Required by the AWS provider CustomizeDiff when capacity_provider_strategy is changing. Does not redeploy on every apply; Terraform only sends UpdateService when the service resource has a diff."
  type        = bool
  default     = true
}

variable "service_subnets" {
  description = "Subnets for service"
  type        = list(string)
}

variable "lb_listener_arn" {
  description = "Listener arn for load balancer connection"
  type        = string
  default     = null
}

variable "deployment_maximum_percent" {
  description = "deployment_maximum_percent. For example 200 will create twice more container and if everything is ok, deployment is succesfull."
  default     = 200
  type        = number
}

variable "deployment_minimum_healthy_percent" {
  description = "deployment_minimum_healthy_percent."
  default     = 100
  type        = number
}

variable "health_check_grace_period_seconds" {
  description = "health_check_grace_period_seconds"
  type        = number
  default     = null
}

variable "health_check" {
  description = "Custom healthcheck for target group."
  type        = any
  default     = null
}

variable "vpc_id" {
  description = "VPC id."
  type        = string
}

variable "deregistration_delay" {
  default     = 5
  type        = number
  description = "Deregistration delay for target group."
}

#variable "target_group_arn" {
#  default     = null
#  description = "Custom target group arn."
#  type        = string
#}

variable "route_53_zone_id" {
  description = "Route 53 zone id."
  type        = string
  default     = null
}

variable "task_role_policy_json" {
  description = "Additional inline policies for task role of ECS container. Map of policy names (keys) to policy JSON documents (values). Format: {'policy_name' = 'policy_json'}. Policy JSON can come from data.aws_iam_policy_document resources."
  type        = map(string)
  default     = {}
}

variable "task_exec_role_policy_json" {
  description = "Additional inline policies for task execution role of ECS container. Map of policy names (keys) to policy JSON documents (values). Format: {'policy_name' = 'policy_json'}. Policy JSON can come from data.aws_iam_policy_document resources."
  type        = map(string)
  default     = {}
}

variable "lb_arn" {
  description = "Load balancer arn."
  type        = string
  default     = null
}

variable "assign_public_ip" {
  default     = false
  type        = bool
  description = "Assign_public_ip set true if you are using public subnets."
}

variable "security_groups" {
  description = "additional security_groups for service"
  type        = list(string)
  default     = []
}

variable "retention_in_days" {
  description = "retention_in_days"
  type        = number
  default     = 60
}

variable "tg_target_type" {
  description = "target group target type(ip or instance etc)"
  default     = "ip"
  type        = string
}

variable "tg_protocol" {
  description = "target group protocol(for example 'HTTP' or 'TCP')"
  default     = "HTTP"
  type        = string
}

variable "create_ssl" {
  type        = bool
  default     = true
  description = "defines if create ssl for services domains"
}

variable "vpc_cidr_block" {
  type        = string
  default     = null
  description = "cidr block for vpc. Use that variable when you dont have previously created VPC"
}

variable "route_53_zone_name" {
  type        = string
  default     = null
  description = "route 53 zone name. Use only when you dont have previously created Route53 zone"
}

variable "lb_dns_name" {
  type        = string
  default     = null
  description = "Load balancer dns name. Use only if you dont have previously created Load Balancer"
}

# scaling

variable "min_service_tasks" {
  description = "Minimum service tasks."
  type        = number
  default     = null
}

variable "max_service_tasks" {
  description = "Maximum service tasks."
  type        = number
  default     = null
}

variable "cpu_scaling_target_value" {
  description = "cpu_scaling target_value"
  type        = number
  default     = null
}

variable "cpu_scale_in_cooldown" {
  description = "cpu scale_in_cooldown"
  type        = number
  default     = null
}

variable "cpu_scale_out_cooldown" {
  description = "cpu scale_out_cooldown"
  type        = number
  default     = null
}

variable "memory_scaling_target_value" {
  description = "memory scaling_target_value"
  type        = number
  default     = null
}

variable "memory_scale_in_cooldown" {
  description = "memory scale_in_cooldown"
  type        = number
  default     = null
}

variable "memory_scale_out_cooldown" {
  description = "memory scale_out_cooldown"
  type        = number
  default     = null
}

variable "capacity_provider_strategy" {
  description = "capacity_provider_strategy"
  type        = any
  default     = {}
}

variable "ordered_placement_strategy" {
  description = "ordered_placement_strategy"
  type        = any
  default     = {}
}

variable "placement_constraints" {
  description = "placement_constraints"
  type        = any
  default     = {}
}

variable "parameter_prefix" {
  description = "prefix for parameter store parameter. For example '/develop/service/'. So parameter 'DEBUG' will have '/develop/service/DEBUG' name on the parameter store"
  type        = string
  default     = null
}

variable "secret_name_prefix" {
  description = "Prefix for Secrets Manager secrets created by the module. For example '/develop/service/'. Secret 'DEBUG' becomes '/develop/service/DEBUG'. Defaults to /{environment}/{service_name}/{container_name}/ per container."
  type        = string
  default     = null
}

variable "deployment_circuit_breaker" {
  description = "deployment_circuit_breaker configuration"
  type        = any
  default     = {}
}

variable "lb_zone_id" {
  description = "load balancer zone id"
  type        = string
  default     = null
}

variable "create_service_discovery" {
  description = "creates service discovery service and connects in to ecs service"
  type        = bool
  default     = false
}

variable "discovery_registry_id" {
  description = "service discovery registry_id"
  type        = string
  default     = null
}

variable "protocol_version" {
  description = "target group protocol version"
  type        = string
  default     = null
}

variable "volumes" {
  description = "Name-only task volumes (Fargate scratch / bind mounts on ephemeral storage). Mount them from a container with mount_points. An empty set emits no volume blocks. Names must not overlap efs_volumes or docker_volume."
  type        = set(string)
  default     = []
}

variable "docker_volume" {
  description = "docker volume"
  type        = any
  default     = null
}

variable "efs_volumes" {
  description = "Map of EFS volumes to mount. Each key is a volume name, value contains volume configuration."
  type        = map(any)
  default     = {}
}

variable "efs_volume" {
  description = "Single EFS volume (deprecated, use efs_volumes instead)"
  type        = any
  default     = null
}

variable "runtime_platform" {
  description = "runtime platform"
  type        = any
  default     = null
}

variable "external_dns" {
  description = "when you dont have route53 zone, you can use external dns"
  type        = any
  default     = null
}

variable "external_domain" {
  description = "when true, zone_id will be null for ACM and Route53 records will not be created"
  type        = bool
  default     = false
}




