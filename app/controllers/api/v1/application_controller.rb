# frozen_string_literal: true

class Api::V1::ApplicationController < ApplicationController
  before_action :set_user

  private

  def set_user
    @user = User.find_by(email: "hoangthai.ftu53@gmail.com")
  end
end