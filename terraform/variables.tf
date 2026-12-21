variable "project" {
  description = "Name prefix for every resource (networks and hosts)"
  type        = string
  default     = "gw"
}

variable "host_image" {
  description = "Blank server image both hosts boot from (Ansible decides what they become)"
  type        = string
  default     = "debian:bookworm-slim"
}

variable "front_port" {
  description = "Host port published for the front host (what users hit)"
  type        = number
  default     = 8080
}

variable "app_port" {
  description = "Port the service listens on INSIDE the front host"
  type        = number
  default     = 80
}