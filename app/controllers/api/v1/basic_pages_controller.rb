# frozen_string_literal: true

module Api
  module V1
    class BasicPagesController < ApplicationController
      def home
        user = User.find_by(email: 'hoangthai.ftu53@gmail.com')

        render_success(UserBlueprint.render_as_hash(user, view: :profile))
      end

      def contact; end

      def about
        user = User.find_by(email: 'hoangthai.ftu53@gmail.com')

        render_success(UserBlueprint.render_as_hash(user, view: :profile))
      end
    end
  end
end
