require "test_helper"

class PetTest < ActiveSupport::TestCase
  def owner
    @owner ||= Owner.create!(
      first_name: "O", last_name: "Wner",
      email: "owner_#{SecureRandom.hex(4)}@example.com",
      phone: "+56 9 0000 0000", address: "X"
    )
  end

  def valid_attributes
    {
      name:          "rex",
      species:       "dog",
      breed:         "Mixed",
      date_of_birth: 2.years.ago.to_date,
      weight:        15.0,
      owner:         owner
    }
  end

  test "is valid with all required attributes" do
    assert Pet.new(valid_attributes).valid?
  end

  test "is invalid without name" do
    pet = Pet.new(valid_attributes.merge(name: nil))
    assert_not pet.valid?
    assert_includes pet.errors[:name], "can't be blank"
  end

  test "is invalid without species" do
    pet = Pet.new(valid_attributes.merge(species: nil))
    assert_not pet.valid?
    assert_includes pet.errors[:species], "can't be blank"
  end

  test "is invalid without date_of_birth" do
    pet = Pet.new(valid_attributes.merge(date_of_birth: nil))
    assert_not pet.valid?
    assert_includes pet.errors[:date_of_birth], "can't be blank"
  end

  test "is invalid without weight" do
    pet = Pet.new(valid_attributes.merge(weight: nil))
    assert_not pet.valid?
    assert_includes pet.errors[:weight], "can't be blank"
  end

  test "is invalid without owner" do
    pet = Pet.new(valid_attributes.merge(owner: nil))
    assert_not pet.valid?
    assert_includes pet.errors[:owner], "must exist"
  end

  test "is invalid with a species not in the allowed list" do
    pet = Pet.new(valid_attributes.merge(species: "dragon"))
    assert_not pet.valid?
    assert pet.errors[:species].any?
  end

  test "accepts each allowed species" do
    Pet::SPECIES.each do |species|
      pet = Pet.new(valid_attributes.merge(species: species))
      assert pet.valid?, "Pet with species '#{species}' should be valid"
    end
  end

  test "is invalid with weight equal to zero" do
    pet = Pet.new(valid_attributes.merge(weight: 0))
    assert_not pet.valid?
    assert_includes pet.errors[:weight], "must be greater than 0"
  end

  test "is invalid with negative weight" do
    pet = Pet.new(valid_attributes.merge(weight: -1.5))
    assert_not pet.valid?
    assert_includes pet.errors[:weight], "must be greater than 0"
  end

  test "is invalid with date_of_birth in the future" do
    pet = Pet.new(valid_attributes.merge(date_of_birth: 1.week.from_now.to_date))
    assert_not pet.valid?
    assert_includes pet.errors[:date_of_birth], "cannot be in the future"
  end

  test "capitalizes name before saving" do
    pet = Pet.create!(valid_attributes.merge(name: "buddy"))
    assert_equal "Buddy", pet.name
  end
end
