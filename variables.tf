variable "container_name" {
  description = "Name of the practice web container."
  type        = string
  default     = "terraform-practice-web"
}

variable "host_port" {
  description = "Local port used to access the web server."
  type        = number
  default     = 8081

  validation {
    condition = (
      var.host_port >= 1024 &&
      var.host_port <= 65535 &&
      floor(var.host_port) == var.host_port
    )
    error_message = "Use a whole-number port between 1024 and 65535."
  }
}