# frozen_string_literal: true

require 'webrick'

# Serve the files of the scenario via HTTP on port 65535
Before('@webserver') do
  @webserver = WEBrick::HTTPServer.new(
    BindAddress: '127.0.0.1',
    Port: 65_535,
    DocumentRoot: expand_path('.'),
    Logger: WEBrick::Log.new(File::NULL),
    AccessLog: []
  )
  @webserver_thread = Thread.new { @webserver.start }
end

After('@webserver') do
  @webserver.shutdown
  @webserver_thread.join
end
