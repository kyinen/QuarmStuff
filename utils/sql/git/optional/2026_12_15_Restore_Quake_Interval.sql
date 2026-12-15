-- Apply manually to restore the 7-10 day automatic quake interval (seconds).
-- These rules apply on the next schedule roll. The stored quake time is preserved.
-- Update existing overrides in all configured rulesets and ensure ruleset 1
-- has values if the server has been using its compiled defaults.
UPDATE rule_values
SET rule_value = CASE rule_name
    WHEN 'Quarm:QuakeMinVariance' THEN '604800'
    WHEN 'Quarm:QuakeMaxVariance' THEN '864000'
END
WHERE rule_name IN ('Quarm:QuakeMinVariance', 'Quarm:QuakeMaxVariance');

INSERT INTO rule_values (ruleset_id, rule_name, rule_value, notes)
VALUES
    (1, 'Quarm:QuakeMinVariance', '604800', '7 days'),
    (1, 'Quarm:QuakeMaxVariance', '864000', '10 days')
ON DUPLICATE KEY UPDATE rule_value = VALUES(rule_value);
