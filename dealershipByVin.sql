SELECT dealerships.name, dealerships.address , dealerships.phone
FROM dealerships INNER JOIN vehicles
ON dealerships.dealership_id = vehicles.dealership_id
WHERE vin = "1HGCM82633A000001" 