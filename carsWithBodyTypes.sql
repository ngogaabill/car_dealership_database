SELECT dealerships.name, dealerships.address , dealerships.phone
FROM dealerships INNER JOIN vehicles
ON dealerships.dealership_id = vehicles.dealership_id
WHERE color = "Red" AND make = "Ford" AND model = "Mustang"