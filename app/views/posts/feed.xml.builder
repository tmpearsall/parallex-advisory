xml.instruct!
xml.rss version: "2.0" do
  xml.channel do
    xml.title "Parallex blog"
    xml.link posts_url
    xml.description "How to judge technology when you are the one writing the check."
    xml.language "en-us"
    @posts.each do |post|
      xml.item do
        xml.title post.title
        xml.link post_url(post)
        xml.guid post_url(post), isPermaLink: "true"
        xml.pubDate post.published_at.rfc2822
        xml.description post.summary.to_s
      end
    end
  end
end
