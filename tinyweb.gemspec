Gem::Specification.new do |s|
  s.name        = "tinyweb"
  s.version     = "0.1.0"
  s.summary     = "Tiny web router/server for Ruby"
  s.description = "A minimal Flask-like web framework for Ruby"
  s.authors     = ["Egor Babanakov"]
  s.email       = ["egor.myrland.official@gmail.com"]
  s.files       = Dir["lib/**/*.rb"] + ["README.md"]
  s.require_paths = ["lib"]
  s.license     = "MIT"
  s.required_ruby_version = ">= 3.0"
end