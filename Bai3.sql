CREATE DATABASE db_session05_bai03;
USE db_session05_bai03;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,
    trust_score INT NOT NULL,
    distance_km DECIMAL(4,2) NOT NULL
);

INSERT INTO Drivers (driver_id, driver_name, status, trust_score, distance_km)
VALUES
(1, 'Nguyễn Văn A', 'AVAILABLE', 95, 1.5),
(2, 'Trần Thị B', 'AVAILABLE', 82, 0.8),
(3, 'Phạm Văn C', 'LOCKED', 80, 0.5),
(4, 'Hoàng Thị D', 'AVAILABLE', 92, 2.0),
(5, 'Vũ Văn E', 'AVAILABLE', 45, 1.2),
(6, 'Lê Thị F', 'BUSY', 70, 0.5);

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;