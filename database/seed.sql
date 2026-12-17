INSERT INTO roles (id, name, description)
VALUES
    (1, 'SUPER_ADMIN', 'Platform administrator'),
    (2, 'BUSINESS_ADMIN', 'Business administrator'),
    (3, 'EMPLOYEE', 'Business employee')
ON CONFLICT (id) DO NOTHING;

SELECT setval(
    pg_get_serial_sequence('roles', 'id'),
    (SELECT MAX(id) FROM roles)
);