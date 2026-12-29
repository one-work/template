dir = ENV['PWD']

port 3000
workers 2
threads 2, 12
environment 'production'
directory dir

bind "unix://#{File.expand_path('tmp/sockets/puma.sock', dir)}"
pidfile "#{File.expand_path('tmp/pids/puma.pid', dir)}"
state_path "#{File.expand_path('tmp/sockets/puma.state', dir)}"
stdout_redirect 'log/puma.stdout.log', 'log/puma.stdout.log', true
activate_control_app 'tcp://0.0.0.0:9293', { auth_token: '123456' }

before_fork do
  ActiveRecord::Base.connection_pool.disconnect!
end

after_booted do
  Thread.new do
    url = "https://one.work/e2b/instances/#{ENV['INSTANCE']}/up"
    res = HTTPX.post url
    warn "startup ping ok: #{res.status}/#{url}"
  rescue => e
    warn "startup ping failed: #{e.message}"
  end
end

before_worker_boot do
  ActiveRecord::Base.establish_connection if defined?(ActiveRecord)
end

before_restart do
  puts "\n-----> On restart"
  puts "env: #{@options[:environment]}"
  puts "pidfile: #{@options[:pidfile]}"
  puts "binds: #{@options[:binds]}"
  puts "control_url: #{@options[:control_url]}"
end
