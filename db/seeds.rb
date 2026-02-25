puts "Nettoyage"
Garden.destroy_all
Plant.destroy_all

plants = [
 {
  name: "Caryota",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/caryota.jpg?raw=true"
 },
 {
  name: "dieffenbachia",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/caryota.jpg?raw=true"
 },
 {
  name: "monstera",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/monstera.jpg?raw=true"
 },
 {
  name: "philo",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/philo.jpg?raw=true"
 },
 {
  name: "Caryota 2",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/caryota.jpg?raw=true"
 },
 {
  name: "dieffenbachia 2",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/caryota.jpg?raw=true"
 },
 {
  name: "monstera 2",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/monstera.jpg?raw=true"
 },
 {
  name: "philo 2",
  image_url:
   "https://github.com/lewagon/fullstack-images/blob/master/rails/parks-and-plants/plants/philo.jpg?raw=true"
 }
]


puts "Création de gardens ..."

Garden.create!(
  name: "My Little Garden",
  banner_url: "https://raw.githubusercontent.com/lewagon/fullstack-images/master/rails/parks-and-plants/garden_1.jpg"
)

Garden.create!(
  name: "My Other Garden",
  banner_url: "https://raw.githubusercontent.com/lewagon/fullstack-images/master/rails/parks-and-plants/garden_2.jpg"
)

puts "#{Garden.count} gardens created"


puts "Création de plants ..."

plants.each do |plant|
  Plant.create!(
    name: plant[:name],
    image_url: plant[:image_url],
    garden: Garden.all.sample
  )
end

puts "#{Plant.count} plants created"
