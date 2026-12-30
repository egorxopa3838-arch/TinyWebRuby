# tinyweb

A minimal web framework for Ruby, inspired by Flask.

## Features
- Simple route registration (`get "/path" do ... end`)
- Built-in HTTP server (WEBrick)
- UTF-8 HTML responses
- Lightweight, no external dependencies

## Installation

Build and install from source:

```bash
gem build tinyweb.gemspec
gem install ./tinyweb-0.1.0.gem