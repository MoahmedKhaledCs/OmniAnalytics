

SELECT TOP 5 * FROM used_cars_cleanV1;
SELECT COUNT(*) FROM used_cars_cleanV1;
SELECT ORDINAL_POSITION, COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'used_cars_cleanV1'
ORDER BY ORDINAL_POSITION;

---------------------------------------------------

CREATE TABLE dim_fuel_type (
    fuel_type_id INT IDENTITY(1,1) PRIMARY KEY,
    fuel_type    NVARCHAR(50) NOT NULL
);


INSERT INTO dbo.dim_fuel_type (fuel_type)
SELECT DISTINCT Fuel_Type
FROM dbo.used_cars_cleanV1;


---------------------

CREATE TABLE dbo.dim_trim (
    trim_id INT IDENTITY(1,1) PRIMARY KEY,
    trim    NVARCHAR(100) NOT NULL
);
CREATE TABLE dbo.dim_color (
    color_id INT IDENTITY(1,1) PRIMARY KEY,
    color    NVARCHAR(50) NOT NULL
);
CREATE TABLE dbo.dim_body_shape (
    body_shape_id INT IDENTITY(1,1) PRIMARY KEY,
    body_shape    NVARCHAR(50) NOT NULL
);
CREATE TABLE dbo.dim_transmission (
    transmission_id INT IDENTITY(1,1) PRIMARY KEY,
    transmission    NVARCHAR(50) NOT NULL
);
CREATE TABLE dbo.dim_condition (
    condition_id INT IDENTITY(1,1) PRIMARY KEY,
    condition    NVARCHAR(50) NOT NULL
);

-------------------

INSERT INTO dbo.dim_trim (trim)
SELECT DISTINCT Trim
FROM dbo.used_cars_cleanV1;



SELECT COUNT(DISTINCT Trim) AS unique_trims
FROM dbo.used_cars_cleanV1;

INSERT INTO dbo.dim_color (color)
SELECT DISTINCT Color
FROM dbo.used_cars_cleanV1;
----------
INSERT INTO dbo.dim_body_shape (body_shape)
SELECT DISTINCT Body_Shape
FROM dbo.used_cars_cleanV1;
        -------
INSERT INTO dbo.dim_transmission (transmission)
SELECT DISTINCT Transmission
FROM dbo.used_cars_cleanV1;
-----------------------------------
INSERT INTO dbo.dim_condition (condition)
SELECT DISTINCT Condition
FROM dbo.used_cars_cleanV1;

-----Fill vlaues

ALTER TABLE dbo.used_cars_cleanV1
ADD fuel_type_id INT, trim_id INT, color_id INT,
    body_shape_id INT, transmission_id INT, condition_id INT;
GO


UPDATE f
SET f.fuel_type_id    = (SELECT fuel_type_id    FROM dbo.dim_fuel_type    WHERE fuel_type    = f.Fuel_Type),
    f.trim_id         = (SELECT trim_id         FROM dbo.dim_trim         WHERE [trim]       = f.[Trim]),
    f.color_id        = (SELECT color_id        FROM dbo.dim_color        WHERE color        = f.Color),
    f.body_shape_id   = (SELECT body_shape_id   FROM dbo.dim_body_shape   WHERE body_shape   = f.Body_Shape),
    f.transmission_id = (SELECT transmission_id FROM dbo.dim_transmission WHERE transmission = f.Transmission),
    f.condition_id    = (SELECT condition_id    FROM dbo.dim_condition    WHERE [condition]  = f.[Condition])
FROM dbo.used_cars_cleanV1 f;
GO

---Relations
ALTER TABLE dbo.used_cars_cleanV1 ADD
 CONSTRAINT FK_cars_fuel_type    FOREIGN KEY (fuel_type_id)    REFERENCES dim_fuel_type(fuel_type_id),
 CONSTRAINT FK_cars_trim         FOREIGN KEY (trim_id)         REFERENCES dbo.dim_trim(trim_id),
 CONSTRAINT FK_cars_color        FOREIGN KEY (color_id)        REFERENCES dbo.dim_color(color_id),
 CONSTRAINT FK_cars_body_shape   FOREIGN KEY (body_shape_id)   REFERENCES dbo.dim_body_shape(body_shape_id),
 CONSTRAINT FK_cars_transmission FOREIGN KEY (transmission_id) REFERENCES dbo.dim_transmission(transmission_id),
 CONSTRAINT FK_cars_condition    FOREIGN KEY (condition_id)    REFERENCES dbo.dim_condition(condition_id);
GO


---FIll fk`s in fact 


ALTER TABLE dbo.used_cars_cleanV1 ADD
 CONSTRAINT FK_cars_fuel_type    FOREIGN KEY (fuel_type_id)    REFERENCES dbo.dim_fuel_type(fuel_type_id),
 CONSTRAINT FK_cars_trim         FOREIGN KEY (trim_id)         REFERENCES dbo.dim_trim(trim_id),
 CONSTRAINT FK_cars_color        FOREIGN KEY (color_id)        REFERENCES dbo.dim_color(color_id),
 CONSTRAINT FK_cars_body_shape   FOREIGN KEY (body_shape_id)   REFERENCES dbo.dim_body_shape(body_shape_id),
 CONSTRAINT FK_cars_transmission FOREIGN KEY (transmission_id) REFERENCES dbo.dim_transmission(transmission_id),
 CONSTRAINT FK_cars_condition    FOREIGN KEY (condition_id)    REFERENCES dbo.dim_condition(condition_id);
GO



--Drop columns from Fact
ALTER TABLE dbo.used_cars_cleanV1
DROP COLUMN Fuel_Type, [Trim], Color, Body_Shape, Transmission, [Condition];
GO
SELECT TOP 5 f.*, ft.fuel_type
FROM dbo.used_cars_cleanV1 f
JOIN dbo.dim_fuel_type ft ON ft.fuel_type_id = f.fuel_type_id;