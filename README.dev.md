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
bundle exec rake release       # tag, push and publish the version in version.rb
```

## Test

```
bundle exec rspec spec/parser_spec.rb
bundle exec cucumber features/resolve_proxy.feature
```

Scenarios tagged `@webserver` start a web server on `127.0.0.1:65535`.

## Conventions

- Fix bugs test-first.
- `.rubocop_todo.yml` lists offences of old code. Do not add new code to it.
- Record user visible changes in `History.md`.
