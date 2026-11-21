require "test_helper"

class UserProfileTest < ActiveSupport::TestCase
  test "stores a name, description, and profile picture for one user" do
    profile = users(:one).create_user_profile!(
      first_name: "Ada",
      last_name: "Lovelace",
      description: "Writes about analytic engines."
    )
    profile.profile_picture.attach(
      io: StringIO.new("png-bytes"),
      filename: "ada.png",
      content_type: "image/png"
    )

    assert profile.reload.profile_picture.attached?
    assert_equal "Ada", profile.first_name
    assert_equal "Lovelace", profile.last_name
    assert_equal "Writes about analytic engines.", profile.description
    assert_equal "ada.png", profile.profile_picture.filename.to_s
    assert_equal users(:one), profile.user
  end

  test "rejects a profile picture that is not an image" do
    profile = users(:one).create_user_profile!(first_name: "Grace", last_name: "Hopper")
    profile.profile_picture.attach(
      io: StringIO.new("not-an-image"),
      filename: "notes.txt",
      content_type: "text/plain"
    )

    assert_not profile.valid?
    assert_includes profile.errors[:profile_picture], "must be a JPEG, PNG, GIF, or WebP image"
  end

  test "allows only one profile per user" do
    users(:one).create_user_profile!(first_name: "Ada", last_name: "Lovelace")

    duplicate = UserProfile.new(user: users(:one), first_name: "Augusta", last_name: "King")

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:user], "has already been taken"
  end
end
