variable "aws_region" {
  description = "AWS region for the isolated lab"
  type        = string
  default     = "us-east-2"
}

variable "project_prefix" {
  description = "Short name prefix for lab resources"
  type        = string
  default     = "cloudclimb-lab02"
}
