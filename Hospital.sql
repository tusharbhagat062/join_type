CREATE table hospitals (
    id INT PRIMARY KEY,
    hospital_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    capacity INT
);

select * from hospitals

CREATE table patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    hospital_id INT,
    FOREIGN KEY (hospital_id) REFERENCES hospitals(id)
);

INSERT INTO hospitals (id, hospital_name, city, state, capacity) VALUES
(1, 'City Hospital', 'New York', 'NY', 300),
(2, 'General Hospital', 'Los Angeles', 'CA', 250),
(3, 'Mercy Hospital', 'Chicago', 'IL', 200),
(4, 'Saint Mary Hospital', 'Houston', 'TX', 150),
(5, 'County Hospital', 'Phoenix', 'AZ', 100),
(6, 'Central Hospital', 'Philadelphia', 'PA', 350),
(7, 'Community Hospital', 'San Antonio', 'TX', 400),
(8, 'Regional Medical Center', 'San Diego', 'CA', 450),
(9, 'University Hospital', 'Dallas', 'TX', 500),
(10, 'Memorial Hospital', 'San Jose', 'CA', 600);

INSERT into patients (patient_id, patient_name, age, hospital_id) VALUES
(1, 'John Doe', 45, 1),
(2, 'Jane Smith', 30, 2),
(3, 'Alice Johnson', 25, 3),
(4, 'Bob Brown', 50, 4),
(5, 'Charlie Davis', 35, 5),
(6, 'Diana Evans', 40, 6),
(7, 'Frank Green', 55, 7),
(8, 'Grace Harris', 60, 8),
(9, 'Hank Wilson', 70, 9),
(10, 'Ivy Martinez', 28, 10),
(11, 'Jack Lee', 33, 1),
(12, 'Kathy Walker', 29, 2),
(13, 'Larry Hall', 48, 3),
(14, 'Mona Allen', 52, 4),
(15, 'Nina Young', 31, 5),
(16, 'Oscar King', 44, 6),
(17, 'Paula Wright', 38, 7),
(18, 'Quinn Scott', 27, 8),
(19, 'Rita Adams', 36, 9),
(20, 'Sam Baker', 41, 10);


select * from hospitals as h
full join patients as p
on h.id = p.hospital_id


select * from hospitals as h
Left join patients as p
on h.id = p.hospital_id


select * from hospitals as h
Right join patients as p
on h.id = p.hospital_id