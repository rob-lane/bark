require "json"
require "net/http"

namespace :posts do
  desc "Import posts from JSONPlaceholder"
  task import: :environment do
    uri = URI("https://jsonplaceholder.typicode.com/posts")
    response = Net::HTTP.get_response(uri)
    response.value

    entries = JSON.parse(response.body)

    Post.transaction do
      entries.each do |entry|
        Post.create!(
          title: entry.fetch("title"),
          body: entry.fetch("body"),
          user_id: entry.fetch("userId")
        )
      end
    end

    puts "Imported #{entries.size} posts"
  end
end
