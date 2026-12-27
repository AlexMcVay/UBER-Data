## ERD

```mermaid
erDiagram
    LOCATION ||--o{ APP_USER : "home of"
    APP_USER ||--o| RIDER : "can be"
    APP_USER ||--o| DRIVER : "can be"
    DRIVER ||--o{ VEHICLE : owns
    RIDER ||--o{ RIDE : takes
    DRIVER ||--o{ RIDE : drives
    VEHICLE ||--o{ RIDE : "used for"
    LOCATION ||--o{ RIDE : "pickup or dropoff"

    LOCATION {
        number id PK
        varchar2 address
        float x
        float y
    }
    APP_USER {
        number id PK
        varchar2 first_name
        varchar2 last_name
        varchar2 email
        varchar2 phone_number
        number location_id FK
    }
    RIDER {
        number id PK
    }
    DRIVER {
        number id PK
    }
    VEHICLE {
        number id PK
        number driver_id FK
        varchar2 model
        varchar2 license_plate
    }
    RIDE {
        number id PK
        number rider_id FK
        number driver_id FK
        number vehicle_id FK
        number pickup_location FK
        number dropoff_location FK
        date pickup_time
        date dropoff_time
        number price
    }
```
