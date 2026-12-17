xml.instruct!
xml.urlset xmlns: "http://www.sitemaps.org/schemas/sitemap/0.9" do
  [ root_url, how_url, about_url, posts_url ].each { |u| xml.url { xml.loc u } }
  @posts.each do |post|
    xml.url do
      xml.loc post_url(post)
      xml.lastmod (post.updated_at || post.published_at).iso8601
    end
  end
end
