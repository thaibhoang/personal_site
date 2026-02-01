class Api::V1::InquiriesController < ApplicationController
    def create
        Inquiry.create(inquiry_params)

        render_success("Inquiry created successfully", {})
    end

    private

    def inquiry_params
        params.require("inquiry").permit(%i[name email title content phone])
    end
end
