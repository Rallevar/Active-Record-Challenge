require_relative 'ar.rb'

# Create three objects on the Products table using the 3 methods described in the course notes.
# Method 1
plantains = Product.new
plantains.name = "Plantains"
plantains.description = "A bunch of plantains - Average 2 pounds"
plantains.price = 3.50
plantains.stock_quantity = 12

plantains.save!
puts plantains.inspect

#Method 2
lettuce = Product.new(name: "Iceburg Lettuce",
                      description: "1 head of fresh lettuce",
                      price: 1.32,
                      stock_quantity: 12)

lettuce.save!
puts lettuce.inspect

# Method 3 Create Method
burritos = Product.create(  name: "El Monterey Microwave Burrito",
                            description: "Individually packaged microwave burrito.",
                            price: 0.99,
                            stock_quantity: 50)

puts burritos.inspect

# Attempting invalid create.
hungry_man = Product.new( description: "A premade microwaveable diner",
                          stock_quantity: 28)

if (hungry_man.save)
  puts "Hungry Man diners added to database"
  puts hungry_man.inspect
else
  puts "There was an error adding Hungry Man diners to the database"
  hungry_man.errors.messages.each do |column, errors|
    errors.each do |error|
      puts "The #{column} property #{error}."
    end
  end
end
