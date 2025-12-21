categories = [ "Work", "Play", "Other" ]

categories.each do |category|
  Category.find_or_create_by!(title: category)
end

print("Added #{categories.count} categories")
