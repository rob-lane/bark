require "test_helper"

class UserProfilesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    sign_in @user
  end

  test "should show profile" do
    @user.create_user_profile!(first_name: "Ada", last_name: "Lovelace", description: "Mathematician")

    get user_profile_url

    assert_response :success
    assert_select "p", text: "Ada"
    assert_select "p", text: "Lovelace"
    assert_select "p", text: "Mathematician"
  end

  test "should get edit" do
    get edit_user_profile_url

    assert_response :success
    assert_select "input[type=file][name=?][accept=?]", "user_profile[profile_picture]", "image/png,image/jpeg"
    assert_select "input[name=?]", "user_profile[first_name]"
    assert_select "input[name=?]", "user_profile[last_name]"
    assert_select "textarea[name=?]", "user_profile[description]"
  end

  test "should update profile and attach a png" do
    file = Tempfile.new([ "avatar", ".png" ])
    file.binmode
    file.write(Base64.decode64("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=="))
    file.rewind

    patch user_profile_url, params: {
      user_profile: {
        first_name: "Ada",
        last_name: "Lovelace",
        description: "Writes about analytic engines.",
        profile_picture: Rack::Test::UploadedFile.new(file.path, "image/png")
      }
    }

    assert_redirected_to user_profile_url
    profile = @user.reload.user_profile
    assert_equal "Ada", profile.first_name
    assert_equal "Lovelace", profile.last_name
    assert_equal "Writes about analytic engines.", profile.description
    assert profile.profile_picture.attached?
    assert_equal "image/png", profile.profile_picture.content_type
  ensure
    file&.close!
  end

  test "should update profile and attach a jpeg" do
    @user.create_user_profile!(first_name: "Ada", last_name: "Lovelace")
    file = Tempfile.new([ "avatar", ".jpg" ])
    file.binmode
    file.write("jpeg-bytes")
    file.rewind

    patch user_profile_url, params: {
      user_profile: {
        profile_picture: Rack::Test::UploadedFile.new(file.path, "image/jpeg")
      }
    }

    assert_redirected_to user_profile_url
    assert_equal "image/jpeg", @user.reload.user_profile.profile_picture.content_type
  ensure
    file&.close!
  end
end
