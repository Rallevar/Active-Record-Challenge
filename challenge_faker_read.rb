require_relative 'ar.rb'

puts "The database contains the following categories and products. "
puts "-" * 20

Category.find_each do |c|
  puts "\nCategory: #{c.name}"
  puts "-" * 20

  c.products.each do |p|
    puts "* #{p.name} - $#{p.price}"
  end
end

