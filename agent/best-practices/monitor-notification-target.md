# Monitors must page a team channel, not an individual

## Principle
A monitor's notification target must be a team Slack channel or PagerDuty
service — not an individual user.

## Rationale
On-call rotates; individuals leave teams. A monitor wired to `@user-foo`
is on a clock until that user changes role, in which case the alert
silently routes to nobody. Team channels survive personnel changes.

## When an exception is justified
- Temporary monitor (sub-week lifespan) wired during incident response
  while the proper team-routing is being set up.
- Personal investigation monitor on a sandbox workload.

## How to check a draft
Inspect the proposed `notify_target`. If it is `@<user>` (single user),
ask the user whether either of the carve-outs above applies. If not,
suggest the team channel for the service's owning team. The `notify_target`
must start with `@` and reference a team or service, e.g. `@slack-platform-team`
or `@pagerduty-platform-oncall`.
