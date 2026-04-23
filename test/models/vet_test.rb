require "test_helper"

class VetTest < ActiveSupport::TestCase
  def valid_attributes
    {
      first_name:     "Test",
      last_name:      "Vet",
      email:          "vet@example.com",
      phone:          "+56 2 1234 5678",
      specialization: "General Practice"
    }
  end

  test "is valid with all required attributes" do
    assert Vet.new(valid_attributes).valid?
  end

  test "is invalid without first_name" do
    vet = Vet.new(valid_attributes.merge(first_name: nil))
    assert_not vet.valid?
    assert_includes vet.errors[:first_name], "can't be blank"
  end

  test "is invalid without last_name" do
    vet = Vet.new(valid_attributes.merge(last_name: nil))
    assert_not vet.valid?
    assert_includes vet.errors[:last_name], "can't be blank"
  end

  test "is invalid without email" do
    vet = Vet.new(valid_attributes.merge(email: nil))
    assert_not vet.valid?
    assert_includes vet.errors[:email], "can't be blank"
  end

  test "is invalid without specialization" do
    vet = Vet.new(valid_attributes.merge(specialization: nil))
    assert_not vet.valid?
    assert_includes vet.errors[:specialization], "can't be blank"
  end


  test "is invalid with a malformed email" do
    vet = Vet.new(valid_attributes.merge(email: "bad"))
    assert_not vet.valid?
    assert_includes vet.errors[:email], "is invalid"
  end

  test "is invalid with a duplicate email" do
    Vet.create!(valid_attributes)
    duplicate = Vet.new(valid_attributes.merge(first_name: "Another"))
    assert_not duplicate.valid?
    assert_includes duplicate.errors[:email], "has already been taken"
  end


  test "normalizes email to lowercase and strips whitespace before validation" do
    vet = Vet.create!(valid_attributes.merge(email: "  Some.Vet@Example.COM  "))
    assert_equal "some.vet@example.com", vet.email
  end
end
