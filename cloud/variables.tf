variable "teams_alerts_webhook_url" {
  description = "Teams Workflows webhook that receives alert cards. Set by init as the TEAMS_ALERTS_WEBHOOK_URL GitHub secret."
  type        = string
  sensitive   = true
  ephemeral   = true

  validation {
    condition     = startswith(var.teams_alerts_webhook_url, "https://")
    error_message = "teams_alerts_webhook_url must be an https URL (is the TEAMS_ALERTS_WEBHOOK_URL secret set?)."
  }
}

# Not ephemeral: AMG's smtp password isn't write-only, so the value is stored in cloud.tfstate.
variable "resend_api_key" {
  description = "Resend API key AMG uses as its SMTP password. Set by init as the RESEND_API_KEY GitHub secret."
  type        = string
  sensitive   = true

  validation {
    condition     = startswith(var.resend_api_key, "re_")
    error_message = "resend_api_key must start with re_ (is the RESEND_API_KEY secret set?)."
  }
}
