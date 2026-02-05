class Api::V1::BlogsController < Api::V1::ApplicationController
  def index
    blogs = @user.blogs

    render_success("Successfully retrieved data", BlogBlueprint.render_as_hash(blogs))
  end

  def show
    blog = @user.blogs.find(params[:id])

    render_success("Successfully retrieved data", BlogBlueprint.render_as_hash(blog, view: :association))
  end
end