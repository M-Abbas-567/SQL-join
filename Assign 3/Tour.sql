CREATE TABLE Trips (
    DriverID INT,
    TripFare DECIMAL(10,2)
);

INSERT INTO Trips (DriverID, TripFare) VALUES
(1, 15000),
(1, 20000),
(1, 18000),
(2, 5000),
(2, 12000),
(3, 30000),
(3, 25000);
SELECT 
    DriverID,
    SUM(TripFare) AS TotalFare
FROM Trips
GROUP BY DriverID
HAVING SUM(TripFare) > 50000;