# frozen_string_literal: true

require 'test_helper'

class BasicPagesControllerTest < ActionDispatch::IntegrationTest
  test 'should get home' do
    get basic_pages_home_url
    assert_response :success
  end

  test 'should get contact' do
    get basic_pages_contact_url
    assert_response :success
  end

  test 'should get about' do
    get basic_pages_about_url
    assert_response :success
  end
end
