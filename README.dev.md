# Developer Guide

Developer and tooling documentation for this project. End-user documentation
belongs in `README.md`.

## Prerequisites

- Ruby 3.3 or newer with headers, a C compiler
- Bundler

## Build

```
script/bootstrap               # install dependencies
bundle exec rake build         # build the gem into pkg/
bundle exec rake install       # build and install the gem locally
```

## Commands

```
bundle exec rake -T            # list all tasks
bundle exec rake test          # rubocop, rspec and cucumber (default task)
bundle exec rake test:rubocop  # linter
bundle exec rake test:rspec    # specs
bundle exec rake test:cucumber # features, runs the "all" profile
bundle exec cucumber           # features tagged "@wip" only
script/test                    # same as "rake test"
script/console                 # interactive console
docker build -t proxy_pac_rb . # build the docker image
script/smoke_test_image proxy_pac_rb  # check the image
```

## Test

```
bundle exec rspec spec/parser_spec.rb
bundle exec cucumber features/resolve_proxy.feature
```

Scenarios tagged `@webserver` start a web server on `127.0.0.1:65535`.

## Release

1. Update `lib/proxy_pac_rb/version.rb` and `History.md`, merge to `master`.
2. Tag that commit and push the tag: `git tag v4.0.0 && git push origin v4.0.0`.

`.github/workflows/release.yml` then runs the CI suite, publishes the gem to
rubygems.org and the image to `ghcr.io/feduxorg/proxy_pac_rb` (amd64, arm64).

Needed once:

- GitHub organization secret `RUBYGEMS_API_KEY`, shared with this repository:
  a rubygems.org API key with the "Push rubygem" scope of an owner of
  `proxy_pac_rb`. The gem requires MFA, so the MFA level of that account needs
  to be "UI and gem signin": "UI and API" asks for a one time password, which
  the workflow cannot enter.
- GitHub, after the first release: set the visibility of the package
  `proxy_pac_rb` to public.
- Optional: add required reviewers to the GitHub environment `release`.

## Conventions

- Fix bugs test-first.
- `.rubocop_todo.yml` lists offences of old code. Do not add new code to it.
- Record user visible changes in `History.md`.
