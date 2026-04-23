
puts "Clearing database..."
Treatment.destroy_all
Appointment.destroy_all
Pet.destroy_all
Vet.destroy_all
Owner.destroy_all


puts "Creating owners..."

owner1 = Owner.create!(
  first_name: "Camila",
  last_name:  "Fernández",
  email:      "camila.fernandez@example.cl",
  phone:      "+56 9 8123 4567",
  address:    "Av. Las Condes 1234, Las Condes, Santiago"
)

owner2 = Owner.create!(
  first_name: "Diego",
  last_name:  "Martínez",
  email:      "diego.martinez@example.cl",
  phone:      "+56 9 7654 3210",
  address:    "Av. Apoquindo 5678, Las Condes, Santiago"
)

owner3 = Owner.create!(
  first_name: "Valentina",
  last_name:  "Soto",
  email:      "valentina.soto@example.cl",
  phone:      "+56 9 9876 5432",
  address:    "Av. Vitacura 9012, Vitacura, Santiago"
)


puts "Creating pets..."

pet1 = owner1.pets.create!(
  name:          "Toby",
  species:       "dog",
  breed:         "Golden Retriever",
  date_of_birth: Date.new(2020, 5, 14),
  weight:        28.5
)

pet2 = owner1.pets.create!(
  name:          "Luna",
  species:       "cat",
  breed:         "Siamese",
  date_of_birth: Date.new(2021, 9, 3),
  weight:        4.2
)

pet3 = owner2.pets.create!(
  name:          "Rocky",
  species:       "dog",
  breed:         "French Bulldog",
  date_of_birth: Date.new(2019, 2, 22),
  weight:        12.8
)

pet4 = owner2.pets.create!(
  name:          "Coco",
  species:       "rabbit",
  breed:         "Holland Lop",
  date_of_birth: Date.new(2022, 7, 10),
  weight:        1.6
)

pet5 = owner3.pets.create!(
  name:          "Mishi",
  species:       "cat",
  breed:         "Persian",
  date_of_birth: Date.new(2018, 11, 30),
  weight:        5.1
)


puts "Creating vets..."

vet1 = Vet.create!(
  first_name:     "Andrés",
  last_name:      "Rojas",
  email:          "andres.rojas@vetclinic.cl",
  phone:          "+56 2 2345 6789",
  specialization: "General Practice"
)

vet2 = Vet.create!(
  first_name:     "Francisca",
  last_name:      "Pérez",
  email:          "francisca.perez@vetclinic.cl",
  phone:          "+56 2 2987 6543",
  specialization: "Surgery"
)

vet3 = Vet.create!(
  first_name:     "Matías",
  last_name:      "Gallardo",
  email:          "matias.gallardo@vetclinic.cl",
  phone:          "+56 2 2456 7890",
  specialization: "Dermatology"
)


puts "Creating appointments..."

appt1 = Appointment.create!(
  pet:    pet1,
  vet:    vet1,
  date:   1.month.ago.change(hour: 10, min: 0),
  reason: "Annual vaccination and general check-up",
  status: :completed
)

appt2 = Appointment.create!(
  pet:    pet3,
  vet:    vet2,
  date:   3.weeks.ago.change(hour: 9, min: 30),
  reason: "Surgical removal of a foreign object",
  status: :completed
)

appt3 = Appointment.create!(
  pet:    pet5,
  vet:    vet3,
  date:   2.weeks.ago.change(hour: 11, min: 0),
  reason: "Recurrent dermatitis and hair loss",
  status: :completed
)

appt4 = Appointment.create!(
  pet:    pet4,
  vet:    vet1,
  date:   5.days.ago.change(hour: 12, min: 0),
  reason: "General check-up",
  status: :cancelled
)

appt5 = Appointment.create!(
  pet:    pet2,
  vet:    vet1,
  date:   3.days.from_now.change(hour: 16, min: 30),
  reason: "Weight control and deworming",
  status: :scheduled
)

appt6 = Appointment.create!(
  pet:    pet1,
  vet:    vet1,
  date:   1.week.from_now.change(hour: 10, min: 30),
  reason: "Post-vaccination check-up",
  status: :scheduled
)

appt7 = Appointment.create!(
  pet:    pet3,
  vet:    vet2,
  date:   Time.current.change(hour: 14, min: 0),
  reason: "Follow-up after surgery",
  status: :in_progress
)

# 
puts "Creating treatments..."

appt1.treatments.create!(
  name:            "Canine hexavalent vaccine",
  medication:      "Nobivac DHPPi+L",
  dosage:          "1 ml subcutaneous",
  notes:           "Applied without adverse reactions. Next booster in 12 months.",
  administered_at: appt1.date + 15.minutes
)

appt1.treatments.create!(
  name:            "Internal antiparasitic",
  medication:      "Drontal Plus",
  dosage:          "1 tablet per 10 kg",
  notes:           "Administered orally. Repeat in 3 months.",
  administered_at: appt1.date + 25.minutes
)

appt2.treatments.create!(
  name:            "General anesthesia",
  medication:      "Propofol + Isoflurane",
  dosage:          "4 mg/kg induction",
  notes:           "Stable throughout the surgery. Uneventful recovery.",
  administered_at: appt2.date + 15.minutes
)

appt2.treatments.create!(
  name:            "Post-op antibiotic",
  medication:      "Amoxicillin + Clavulanic acid",
  dosage:          "12.5 mg/kg every 12h for 7 days",
  notes:           "Start next day. Follow-up in 10 days for stitch removal.",
  administered_at: appt2.date + 2.hours
)

appt3.treatments.create!(
  name:            "Topical antifungal treatment",
  medication:      "Ketoconazole shampoo 2%",
  dosage:          "Apply 2 times per week",
  notes:           "Leave for 10 minutes before rinsing. Reassess in 3 weeks.",
  administered_at: appt3.date + 20.minutes
)

appt7.treatments.create!(
  name:            "Post-surgery wound inspection",
  medication:      "Chlorhexidine solution",
  dosage:          "Topical, once daily",
  notes:           "Wound healing well. Remove stitches next week.",
  administered_at: appt7.date + 10.minutes
)

puts ""
puts "============================================"
puts "Seed completed successfully:"
puts "  Owners:       #{Owner.count}"
puts "  Pets:         #{Pet.count}"
puts "  Vets:         #{Vet.count}"
puts "  Appointments: #{Appointment.count}"
puts "    - upcoming: #{Appointment.upcoming.count}"
puts "    - past:     #{Appointment.past.count}"
puts "  Treatments:   #{Treatment.count}"
puts "============================================"
