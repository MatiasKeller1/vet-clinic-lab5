require "test_helper"

class OwnerTest < ActiveSupport::TestCase
  def valid_attributes
    {
      first_name: "Test",
      last_name:  "User",
      email:      "test@example.com",
      phone:      "+56 9 1234 5678",
      address:    "Some street 123"
    }
  end

  test "is valid with all required attributes" do
    assert Owner.new(valid_attributes).valid?
  end

  test "is invalid without first_name" do
    owner = Owner.new(valid_attributes.merge(first_name: nil))
    assert_not owner.valid?
    assert_includes owner.errors[:first_name], "can't be blank"
  end

  test "is invalid without last_name" do
    owner = Owner.new(valid_attributes.merge(last_name: nil))
    assert_not owner.valid?
    assert_includes owner.errors[:last_name], "can't be blank"
  end

  test "is invalid without email" do
    owner = Owner.new(valid_attributes.merge(email: nil))
    assert_not owner.valid?
    assert_includes owner.errors[:email], "can't be blank"
  end

  test "is invalid without phone" do
    owner = Owner.new(valid_attributes.merge(phone: nil))
    assert_not owner.valid?
    assert_includes owner.errors[:phone], "can't be blank"
  end

  test "is invalid with a malformed email" do
    owner = Owner.new(valid_attributes.merge(email: "not-an-email"))
    assert_not owner.valid?
    assert_includes owner.errors[:email], "is invalid"
  end

  test "is invalid with a duplicate email" do
    Owner.create!(valid_attributes)
    duplicate = Owner.new(valid_attributes.merge(first_name: "Another"))
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:email], "has already been taken"
  end

  test "email uniqueness is case insensitive" do
    Owner.create!(valid_attributes)
    duplicate = Owner.new(valid_attributes.merge(email: "TEST@EXAMPLE.COM"))
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:email], "has already been taken"
  end

  test "normalizes email to lowercase and strips whitespace before validation" do
    owner = Owner.create!(valid_attributes.merge(email: "  Mixed.Case@Example.COM  "))
    assert_equal "mixed.case@example.com", owner.email
  end
end
