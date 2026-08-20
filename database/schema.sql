USE airport_runway_db;
-- AIRLINES
CREATE TABLE Airlines (
    airline_id INT AUTO_INCREMENT PRIMARY KEY,
    airline_name VARCHAR(100) NOT NULL,
    country VARCHAR(50)
);

-- RUNWAYS
CREATE TABLE Runways (
    runway_id INT AUTO_INCREMENT PRIMARY KEY,
    runway_code VARCHAR(10) NOT NULL UNIQUE,
    length_meters INT,
    status ENUM('available', 'occupied', 'maintenance') DEFAULT 'available'
);

-- GATES
CREATE TABLE Gates (
    gate_id INT AUTO_INCREMENT PRIMARY KEY,
    gate_code VARCHAR(10) NOT NULL UNIQUE,
    status ENUM('available', 'occupied') DEFAULT 'available'
);

-- FLIGHTS
CREATE TABLE Flights (
    flight_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_no VARCHAR(10) NOT NULL,
    airline_id INT,
    type ENUM('arrival', 'departure') NOT NULL,
    requested_time DATETIME NOT NULL,
    priority INT DEFAULT 5,          -- lower number = higher priority (e.g. 1 = emergency)
    status ENUM('pending', 'scheduled', 'completed', 'cancelled') DEFAULT 'pending',
    gate_id INT,
    FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id),
    FOREIGN KEY (gate_id) REFERENCES Gates(gate_id)
);

-- RUNWAY ASSIGNMENTS
CREATE TABLE RunwayAssignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_id INT NOT NULL,
    runway_id INT NOT NULL,
    assigned_time DATETIME,
    actual_start DATETIME,
    actual_end DATETIME,
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    FOREIGN KEY (runway_id) REFERENCES Runways(runway_id)
);

-- DELAY LOGS
CREATE TABLE DelayLogs (
    delay_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_id INT NOT NULL,
    delay_minutes INT NOT NULL,
    reason VARCHAR(255),
    logged_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id)
);