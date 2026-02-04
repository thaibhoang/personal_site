class Api::V1::ProjectsController < Api::V1::ApplicationController
  def index
    projects = @user.projects

    render_success("Successfully retrieved data", ProjectBlueprint.render_as_hash(projects))
  end

  def show
    project = @user.projects.find(params[:id])

    render_success("Successfully retrieved data", ProjectBlueprint.render_as_hash(project, view: :association))
  end
end