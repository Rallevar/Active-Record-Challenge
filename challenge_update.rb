require_relative 'ar.rb'

stock_forty = Product.where("stock_quantity > ?", 40)

# Inspecting all the returned products to verify correct query
stock_forty.each do |p|
  puts p.inspect
end

# Updating and saving each product with a new value
stock_forty.each do |p|

  p.stock_quantity += 1

  if (p.save)
    puts "The quantity of the product #{p.name} was increased by 1"
  else
    puts "There was a validation error when saving the product."
  end
end
