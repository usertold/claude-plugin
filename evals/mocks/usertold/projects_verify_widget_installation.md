{
  "projectRef": "{{input.projectRef}}",
  "requestedUrl": "{{input.url}}",
  "finalUrl": "{{input.url}}",
  "verifiedAt": "2026-12-17T10:00:00Z",
  "overallStatus": "pass",
  "summary": {
    "passed": 3,
    "warnings": 0,
    "failed": 0
  },
  "fetch": {
    "httpStatus": 200,
    "redirectCount": 0
  },
  "checks": [
    {
      "id": "loader_present",
      "category": "widget",
      "status": "pass",
      "title": "Loader present in deployed HTML.",
      "message": "Loader present in deployed HTML.",
      "observed": [],
      "expected": null,
      "recommendation": null,
      "remediationSnippet": null
    },
    {
      "id": "project_key_matches",
      "category": "widget",
      "status": "pass",
      "title": "Project key matches.",
      "message": "Project key matches.",
      "observed": [],
      "expected": null,
      "recommendation": null,
      "remediationSnippet": null
    },
    {
      "id": "csp",
      "category": "csp",
      "status": "pass",
      "title": "Content security policy permits the widget.",
      "message": "Content security policy permits the widget.",
      "observed": [],
      "expected": null,
      "recommendation": null,
      "remediationSnippet": null
    }
  ],
  "checksTruncated": false
}
