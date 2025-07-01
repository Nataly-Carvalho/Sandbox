class PostSerializer
  def self.call(post)
    {
      id: post.id,
      title: post.title,
      content: post.content,
      user_id: post.user_id,
      status: post.status,
      published_at: post.published_at,
      created_at: post.created_at,
      updated_at: post.updated_at
    }
  end
end
