Category.destroy_all
Product.destroy_all

snacks = {
  "Sweets" => ["Gulab Jamun", "Kaju Katli", "Rasgulla"],
  "Savories" => ["Samosa", "Pakora", "Chakli"],
  "Beverages" => ["Masala Chai", "Lassi", "Filter Coffee"]
}

snacks.each do |category, items|
  cat = Category.create!(name: category)
  items.each do |item|
    Product.create!(
      name: item,
      description: "#{item} is a delicious #{category.downcase} from India.",
      price: rand(1.5..5.0).round(2),
      category: cat
    )
  end
end
