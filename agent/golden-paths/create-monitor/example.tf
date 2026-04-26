resource "datadog_monitor" "example" {
  name    = "<name>"
  type    = "metric alert"
  message = "<message text> Notify: <notify_target>"

  query = "<query>"

  monitor_thresholds {
    critical = 0.02
  }

  evaluation_delay = 60
  include_tags     = true
  notify_no_data   = false

  tags = ["team:<team>", "env:<env>"]
}
