# Security and Privacy

## Scope

This policy applies to all repositories in the openworks GitHub organization.

## Reporting a vulnerability

Do not open a public issue for a suspected vulnerability or privacy exposure.
Use GitHub's private vulnerability reporting feature for the affected
repository. If that feature is unavailable, contact an owner of the openworks
organization privately through their GitHub profile.

Include the affected project, version or commit, reproduction steps, expected
impact, and any suggested mitigation. Please do not access data that is not
yours or disrupt services while investigating.

## Privacy expectations

Projects in this organization should respect the privacy of the people who use
them. Unless a project's documentation clearly states otherwise, contributors
must not:

- add telemetry or analytics that collect user data;
- upload user content, credentials, or other sensitive data off the user's device or outside the project's own infrastructure;
- enable a remote service by default.

Any feature that sends user data to a third party must:

- be explicitly enabled by the user;
- identify the destination and the data being sent;
- document retention and deletion implications;
- fail visibly rather than silently switching providers;
- avoid logging secrets or sensitive content.

Projects may add stricter rules in their own documentation. Where a project's
rules conflict with this policy, the stricter rule applies.