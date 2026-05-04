require "rack/session"
require "sidekiq"
require "sidekiq/web"

redis_url = ENV.fetch("REDIS_URL", "redis://127.0.0.1:6380/1")
Sidekiq.configure_server do |config|
#  config.redis = { url: "redis://testing:6380/1" }
#  config.redis = { db: 1 }
   config.redis = { url: redis_url }
end

Sidekiq.configure_server do |config|
  config.redis = { url: redis_url }
end

secret_key = ENV.fetch("SIDEKIQ_SESSION_SECRET") { "If the secret changes every restart, existing browser sessions stop working, which is why a fixed shared secret is better than SecureRandom.hex(32) every time in a real setup. Sidekiq’s docs specifically note that multiple Web UI instances should share the same secret key so they can decode the same cookies." }

use Rack::Session::Cookie, secret: secret_key, same_site: true, max_age: 86_400

run Sidekiq::Web

#command
#rackup
#"bundle config set --local path vendor/bundle"- to keep in local
# export REDIS_URL=redis://127.0.0.1:6380/1
# echo $REDIS_URL
# redis-server --port 6380
