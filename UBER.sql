/*
 * Oracle SQL: creates the tables for a hypothetical UBER-like ride service.
 *
 * Tables, in the order they are created (each one only points at earlier ones):
 * - location: an address with x and y coordinates
 * - app_user: everyone with an account ("user" is a reserved word in Oracle)
 * - rider:    the users who take rides
 * - driver:   the users who drive
 * - vehicle:  a driver's vehicles
 * - ride:     one trip, with its rider, driver, vehicle, places, times, ratings and price
 *
 * To start over, run the DROP statements at the bottom first.
 */

CREATE TABLE location (
    id NUMBER PRIMARY KEY,
    address VARCHAR2(100),
    x FLOAT,
    y FLOAT
);

CREATE TABLE app_user (
    id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    phone_number VARCHAR2(15),
    email VARCHAR2(100) UNIQUE,
    dob DATE,
    gender VARCHAR2(10),
    pronoun VARCHAR2(50),
    password_hash VARCHAR2(255) NOT NULL,
    is_active NUMBER(1) DEFAULT 1 NOT NULL CHECK (is_active IN (0, 1)),
    location_id NUMBER,
    FOREIGN KEY (location_id) REFERENCES location(id)
);

CREATE TABLE rider (
    id NUMBER PRIMARY KEY,
    FOREIGN KEY (id) REFERENCES app_user(id)
);

CREATE TABLE driver (
    id NUMBER PRIMARY KEY,
    FOREIGN KEY (id) REFERENCES app_user(id)
);

CREATE TABLE vehicle (
    id NUMBER PRIMARY KEY,
    driver_id NUMBER NOT NULL,
    color VARCHAR2(50),
    model VARCHAR2(50),
    license_plate VARCHAR2(9) NOT NULL,
    car_type VARCHAR2(50),
    FOREIGN KEY (driver_id) REFERENCES driver(id)
);

CREATE TABLE ride (
    id NUMBER PRIMARY KEY,
    rider_id NUMBER NOT NULL,
    driver_id NUMBER NOT NULL,
    vehicle_id NUMBER NOT NULL,
    pickup_location NUMBER NOT NULL,
    dropoff_location NUMBER NOT NULL,
    pickup_time DATE NOT NULL,
    dropoff_time DATE,
    rider_rating NUMBER(2, 1),
    driver_rating NUMBER(2, 1),
    price NUMBER(10, 2),
    status VARCHAR2(50),
    FOREIGN KEY (rider_id) REFERENCES rider(id),
    FOREIGN KEY (driver_id) REFERENCES driver(id),
    FOREIGN KEY (vehicle_id) REFERENCES vehicle(id),
    FOREIGN KEY (pickup_location) REFERENCES location(id),
    FOREIGN KEY (dropoff_location) REFERENCES location(id),
    CHECK (dropoff_time >= pickup_time)
);

/*
DROP TABLE ride CASCADE CONSTRAINTS;
DROP TABLE vehicle CASCADE CONSTRAINTS;
DROP TABLE driver CASCADE CONSTRAINTS;
DROP TABLE rider CASCADE CONSTRAINTS;
DROP TABLE app_user CASCADE CONSTRAINTS;
DROP TABLE location CASCADE CONSTRAINTS;
*/
