# Steps

1. **Confirm inputs with the user:**
   - Monitor name
   - Team
   - Environment (`env`)
   - Query (the metric/log/service expression to evaluate)
   - Evaluation window (e.g. `5m`, `15m`)
   - Notify target (e.g. `@slack-platform-team`, `@pagerduty-platform-oncall`)

2. **Apply the pre-draft best-practice check** using the referenced practices
   in `best-practices.md`. Surface any violations before proceeding to draft.

3. **Create `terraform/monitors/<team>.tf`** using the `example.tf`
   template in this directory. Substitute the confirmed inputs.

4. **Format and validate:**
   - Run `terraform fmt` on the new file.
   - Run `terraform validate` in the `terraform/` directory.
   - Halt on any validation failure.

5. **Apply the post-draft best-practice check** against the drafted file.
   Surface any violations and collect override rationale if the user rejects
   a suggestion.

6. **Show the diff to the user and await approval.**

7. **Prepare the PR payload** containing:
   - The drafted file path and contents
   - A PR body from the template below
   - The list of override rationales, if any

8. **Hand off to the `pr-handoff` skill** with the payload.

## PR body template

```
## Summary
Creates Datadog monitor `<name>` for team `<team>` (env: `<env>`).

## Query
`<query>`

## Evaluation
- Window: `<window>`
- Notify target: `<notify_target>`
```
