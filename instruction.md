Read the Apache access log located at /app/access.log.

Generate a JSON report and save it exactly to /app/report.json.

The report must contain the following fields:

- total_requests
- unique_ips
- top_path

1. Create a valid JSON file at /app/report.json.
2. Set total_requests to the total number of log entries.
3. Set unique_ips to the number of distinct client IP addresses.
4. Set top_path to the most frequently requested request path.