variable "project" {
  description = "Nome do projeto"
  type        = string
  default     = "clc16"
}

variable "environment" {
  description = "Ambiente da infraestrutura"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod", "PRD"], var.environment)
    error_message = "O ambiente deve ser dev, prod ou PRD."
  }
}

variable "region" {
  description = "Regiao AWS"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "Informe um CIDR IPv4 valido."
  }
}

variable "subnet_layout" {
  description = "Distribuicao das subnets por zona de disponibilidade"

  type = map(object({
    public_netnum  = number
    private_netnum = number
  }))

  default = {
    "us-east-1a" = {
      public_netnum  = 1
      private_netnum = 11
    }

    "us-east-1c" = {
      public_netnum  = 2
      private_netnum = 12
    }
  }
}
variable "flow_logs_bucket" {
  description = "Bucket S3 de destino dos VPC Flow Logs"
  type        = string
}

variable "vpc_name" {
  description = "Nome da VPC"
  type        = string
}
