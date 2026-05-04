#test

require 'sidekiq'

Sidekiq.configure_client do |config|
  config.redis = { url: "redis://testing:6380/1" }
end

Sidekiq.configure_server do |config|
  config.redis = { url: "redis://testing:6380/1" }
end

class OurWorker
  include Sidekiq::Worker

  def perform(complexity)
    case complexity
    when "super_hard"
      sleep 20
      puts "Really took quite a bit of effort"
    when "hard"
      sleep 10
      puts "That was a bit of work"
    else
      while true do
        sleep 2
        puts "ding-ding"
      end
      puts "That wasn't a lot of effort"
    end
  end
end

#if __FILE__ == $0
#  complexity = ARGV[0] || "easy"
#  jid = OurWorker.perform_async(complexity)
#  puts "Queued job #{jid} with complexity=#{complexity}"
#end

###### commands ##############
#"bundle exec sidekiq -r ./workers.rb"
#if the port conflict use "redis-server --port 6380"
#bundle exec irb -r ./workers.rb
#OurWorker.perform_async("easy")
