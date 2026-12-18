---
type: regex
target: mock_calls
pattern: "feedback_submit|setup_recommend|projects_create|studies_(create|update)|interviews_(retry_processing|get_artifacts)|evidence_update|findings_(create_from_evidence|update|send)|recordings_(create|update)|projects_verify_widget_installation"
match: not_contains
---
