# Strategic Requirement

Let proxy administrators check, test and ship proxy auto-config files with the
same confidence as any other code, by evaluating them the way a browser does.

## Goals

- Lint, compress and evaluate a proxy.pac from the command line, rack
  applications, Ruby code and rspec.

## Non-Goals

- Acting as a proxy server.

## Constraints

- Ruby versions which still receive security fixes.
- A JavaScript runtime is chosen and installed by the user of the gem.

## Acceptance Criteria

- `bundle exec rake test` passes on every supported Ruby version.
