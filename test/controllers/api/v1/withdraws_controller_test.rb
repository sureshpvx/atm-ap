require "test_helper"

class Api::V1::WithdrawsControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get api_v1_withdraws_create_url
    assert_response :success
  end
end
