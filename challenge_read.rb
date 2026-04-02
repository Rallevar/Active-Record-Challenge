require_relative 'ar.rb'

number_of_products = Product.count

puts "There are #{number_of_products} in the products table."

# Selects an object from the Products table (The first object).
test_product = Product.take

# Inspecting the objects attributes
puts test_product.inspect

# The Products table contains 8 columns. ID, name, description, price, stock_quantity, category_id, created_at, and updated_at.
# There is definitely an association to at least one table.  That table would be the category table, as Product contains a
# category_id that relates this object to that table. There are no other columns that contain data unique or primitive enough to be a key column.

# The assignement asked for me to find the total number of products, that value was already generated in the starter files.

# Products above 10 dollars that start with C. There are 9 products that match this query.
ten_dollar_c_products = Product.where("price > ? AND name LIKE ?", 10, 'C%')

ten_dollar_c_products.each do |product|
  puts product.name
end

# Low stock products. There are 8 products low in stock.
low_stock_count = Product.where("stock_quantity < ?", 5).count

puts low_stock_count

# Associations
puts "The test product belongs to the #{test_product.category.name} category."

beverages = Category.where(:name => 'Beverages').first

new_beverage = beverages.products.build(name: "Green Tea",
                                        description: "Individuals pouches of Green Tea 24 per box",
                                        price: 6.89,
                                        stock_quantity: 22)

if (new_beverage.save)
  puts "The beverage was added to the database"
else
  puts "validation error."
end

#Beverages over 20 dollars
bev_over_twenty = beverages.products.where("price > 20")

bev_over_twenty.each do |p|
  puts p.name
end
