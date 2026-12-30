require "webrick"
require_relative "tinyweb/server"

module TinyWeb
  class App
    def initialize
      @routes = {}
    end

    def get(path, &block)
      @routes[path] = block
    end

    def call(path)
      if @routes[path]
        @routes[path].call
      else
        "404 Not Found"
      end
    end

    def run(port = 4567)
      TinyWeb::Server.start(self, port)
    end
  end

  def self.new
    App.new
  end
end