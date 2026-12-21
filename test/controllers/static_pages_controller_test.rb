require "test_helper"

class StaticPagesControllerTest < ActionDispatch::IntegrationTest
  test "should get search_unsplash_collection" do
    get static_pages_search_unsplash_collection_url
    assert_response :success
  end

  test "should get show_unsplash_collection" do
    get static_pages_show_unsplash_collection_url
    assert_response :success
  end
end
