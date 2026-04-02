require_relative 'ar.rb'

# Destroying the objects added in the create challenge.
plantains = Product.where("name = ?", "Plantains").first
burritos = Product.where("id = ?", 234).first
lettuce = Product.where("name = ?", 'Iceburg Lettuce').first

puts plantains.inspect
puts lettuce.inspect
puts burritos.inspect


plantains.destroy unless plantains.nil?
burritos.destroy unless plantains.nil?
lettuce.destroy unless plantains.nil?