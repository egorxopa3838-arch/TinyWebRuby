require "webrick"

module TinyWeb
  module Server
    def self.start(app, port)
      server = WEBrick::HTTPServer.new(Port: port)
      server.mount_proc("/") do |req, res|
        res.body = app.call(req.path)
        res["Content-Type"] = "text/html; charset=utf-8"
      end
      trap("INT") { server.shutdown }
      puts "TinyWeb running on http://localhost:#{port}"
      server.start
    end
  end
end