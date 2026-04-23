module ApplicationHelper
  def friendly_date(date)
    return "—" if date.blank?
    date.strftime("%B %d, %Y")
  end
  def friendly_datetime(datetime)
    return "—" if datetime.blank?
    datetime.strftime("%B %d, %Y at %H:%M")
  end
  def status_badge(appointment)
    colors = {
      "scheduled"   => "primary",
      "in_progress" => "warning text-dark",
      "completed"   => "success",
      "cancelled"   => "secondary"
    }

    badge_class = colors[appointment.status] || "light"
    content_tag(:span, appointment.status.humanize, class: "badge rounded-pill bg-#{badge_class}")
  end
  def full_name(person)
    "#{person.first_name} #{person.last_name}"
  end
  def species_emoji(species)
    case species.to_s.downcase
    when "dog"     then "🐕"
    when "cat"     then "🐈"
    when "rabbit"  then "🐇"
    when "bird"    then "🐦"
    when "reptile" then "🦎"
    else "🐾"
    end
  end
end
