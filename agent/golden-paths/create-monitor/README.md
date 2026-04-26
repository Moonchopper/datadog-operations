# Create Datadog Monitor

**What:** Provisions a Datadog monitor via Terraform.
**Who:** Any product team that needs alerting on a metric, log, or service signal.
**Effort:** One PR to this repo, reviewed by the Platform team.

## Prerequisites
- This repo (`datadog-operations`) is cloned locally.
- A Jira ticket tracking the work.
- Rough answers to: monitor name, query, evaluation window, notify_target.

## Files you will touch
- `terraform/monitors/<team>.tf` — you will create this file.

## Referenced best practices
See `best-practices.md` in this directory for the list of referenced practices.
