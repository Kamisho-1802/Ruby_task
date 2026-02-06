class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    post = Post.find(params[:post_id])
    current_user.like.create(post: post)
    redirect_to root_path
  end

  def destroy
    like = current_user.like.find(params[:id])
    like.destroy
    redirect_to root_path
  end
end
