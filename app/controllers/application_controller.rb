# frozen_string_literal: true

class ApplicationController < ActionController::API

    def render_success(message = "Data processed successfully", data, **options)
        render json: {
            status: "success",
            message: message,
            data: data,
    }.merge(options)
    end
end
