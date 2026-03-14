require "test_helper"

class Api::V1::DepositsControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get api_v1_deposits_create_url
    assert_response :success
  end
end
