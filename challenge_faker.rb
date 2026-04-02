require_relative 'ar.rb'

puts "Generating category and products."

10.times do
  new_category = Category.create(name: Faker::Commerce.department(max: 1, fixed_amount: true))

  puts "#{new_category.name} created"
  10.times do
    new_category.products.create( name: Faker::Commerce.product_name,
                                  description: Faker::Lorem.sentence(word_count: 10),
                                  price: Faker::Commerce.price(range: 1..100),
                                  stock_quantity: Faker::Number.number(digits: 2)
    )
  end

  puts "10 products added to category."
end

