require "test_helper"

class AppointmentTest < ActiveSupport::TestCase
  def owner
    @owner ||= Owner.create!(
      first_name: "O", last_name: "Wner",
      email: "owner_appt_#{SecureRandom.hex(4)}@example.com",
      phone: "+56 9 0000 0000", address: "X"
    )
  end

  def pet
    @pet ||= Pet.create!(
      name: "fido", species: "dog", breed: "Mixed",
      date_of_birth: 1.year.ago.to_date, weight: 10,
      owner: owner
    )
  end

  def vet
    @vet ||= Vet.create!(
      first_name: "V", last_name: "Et",
      email: "vet_appt_#{SecureRandom.hex(4)}@example.com",
      phone: "+56 2 0000 0000", specialization: "General Practice"
    )
  end

  def valid_attributes
    {
      pet: pet, vet: vet,
      date:   1.week.from_now,
      reason: "Check-up",
      status: :scheduled
    }
  end

  test "is valid with all required attributes" do
    assert Appointment.new(valid_attributes).valid?
  end

  test "is invalid without date" do
    appt = Appointment.new(valid_attributes.merge(date: nil))
    assert_not appt.valid?
    assert_includes appt.errors[:date], "can't be blank"
  end

  test "is invalid without reason" do
    appt = Appointment.new(valid_attributes.merge(reason: nil))
    assert_not appt.valid?
    assert_includes appt.errors[:reason], "can't be blank"
  end

  test "is invalid without pet" do
    appt = Appointment.new(valid_attributes.merge(pet: nil))
    assert_not appt.valid?
    assert_includes appt.errors[:pet], "must exist"
  end

  test "is invalid without vet" do
    appt = Appointment.new(valid_attributes.merge(vet: nil))
    assert_not appt.valid?
    assert_includes appt.errors[:vet], "must exist"
  end

  test "supports all four status values via the enum" do
    %i[scheduled in_progress completed cancelled].each do |s|
      appt = Appointment.new(valid_attributes.merge(status: s))
      assert appt.valid?, "status #{s} should be valid"
    end
  end

  test "rejects an invalid status symbol" do
    assert_raises(ArgumentError) do
      Appointment.new(valid_attributes.merge(status: :invalid_status))
    end
  end

  test "upcoming scope returns only future appointments" do
    past   = Appointment.create!(valid_attributes.merge(date: 1.day.ago,      status: :completed))
    future = Appointment.create!(valid_attributes.merge(date: 1.day.from_now, status: :scheduled))

    assert_includes     Appointment.upcoming, future
    assert_not_includes Appointment.upcoming, past
  end

  test "past scope returns only past appointments" do
    past   = Appointment.create!(valid_attributes.merge(date: 1.day.ago,      status: :completed))
    future = Appointment.create!(valid_attributes.merge(date: 1.day.from_now, status: :scheduled))

    assert_includes     Appointment.past, past
    assert_not_includes Appointment.past, future
  end
end
