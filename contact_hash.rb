#!/usr/bin/env ruby

# Create a hash to store contact information
contact_info = {
  name: "Juan Pérez",
  email: "juan.perez@example.com",
  phone: "+1-555-123-4567",
  address: {
    street: "123 Main St",
    city: "New York",
    state: "NY",
    zip: "10001"
  },
  social_media: {
    twitter: "@juanperez",
    linkedin: "juan-perez-professional"
  },
  notes: "Cliente importante"
}

# Generate a random filename
random_filename = "contact_#{Time.now.to_i}_#{rand(1000..9999)}.rb"

# Save the hash to the file
File.open(random_filename, 'w') do |file|
  file.write("contact_info = ")
  file.write(contact_info.to_s)
end

puts "Contact information saved to: #{random_filename}"
puts "Content: #{contact_info}"