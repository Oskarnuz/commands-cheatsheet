# 🗄️ Consultas SQL

## 📋 SELECT - Consultas Básicas

```sql
-- Seleccionar todo de una tabla
SELECT * FROM users;

-- Seleccionar columnas específicas
SELECT name, email FROM users;

-- Seleccionar con alias
SELECT name AS nombre, email AS correo FROM users;

-- Seleccionar valores únicos
SELECT DISTINCT city FROM users;

-- Limitar resultados
SELECT * FROM users LIMIT 10;

-- Saltar y limitar (paginación)
SELECT * FROM users LIMIT 10 OFFSET 20;
```

## 🔍 WHERE - Filtros

```sql
-- Filtro simple
SELECT * FROM users WHERE age > 18;

-- Múltiples condiciones (AND)
SELECT * FROM users WHERE age > 18 AND country = 'Colombia';

-- Múltiples condiciones (OR)
SELECT * FROM users WHERE city = 'Bogotá' OR city = 'Medellín';

-- Negación (NOT)
SELECT * FROM users WHERE NOT country = 'Colombia';

-- Valores NULL
SELECT * FROM users WHERE email IS NULL;
SELECT * FROM users WHERE email IS NOT NULL;

-- Rango de valores (BETWEEN)
SELECT * FROM products WHERE price BETWEEN 100 AND 500;

-- Lista de valores (IN)
SELECT * FROM users WHERE country IN ('Colombia', 'Argentina', 'México');

-- Patrón de texto (LIKE)
SELECT * FROM users WHERE email LIKE '%@gmail.com';
SELECT * FROM users WHERE name LIKE 'Juan%';
SELECT * FROM users WHERE name LIKE '%García%';

-- Combinación de condiciones
SELECT * FROM users 
WHERE (age > 18 AND country = 'Colombia') 
   OR (age > 21 AND country = 'USA');
```

## 📊 ORDER BY - Ordenamiento

```sql
-- Ordenar ascendente
SELECT * FROM users ORDER BY age ASC;
SELECT * FROM users ORDER BY age;  -- ASC es por defecto

-- Ordenar descendente
SELECT * FROM users ORDER BY created_at DESC;

-- Ordenar por múltiples columnas
SELECT * FROM users ORDER BY country ASC, age DESC;

-- Ordenar por alias
SELECT name, age * 12 AS months FROM users ORDER BY months DESC;
```

## 🔢 Funciones de Agregación

```sql
-- Contar registros
SELECT COUNT(*) FROM users;
SELECT COUNT(DISTINCT country) FROM users;

-- Suma
SELECT SUM(price) FROM orders;

-- Promedio
SELECT AVG(age) FROM users;

-- Mínimo y Máximo
SELECT MIN(price) FROM products;
SELECT MAX(price) FROM products;

-- Múltiples agregaciones
SELECT 
  COUNT(*) as total_users,
  AVG(age) as average_age,
  MIN(age) as youngest,
  MAX(age) as oldest
FROM users;
```

## 📦 GROUP BY - Agrupación

```sql
-- Agrupar y contar
SELECT country, COUNT(*) as users_count 
FROM users 
GROUP BY country;

-- Agrupar con múltiples columnas
SELECT country, city, COUNT(*) as total 
FROM users 
GROUP BY country, city;

-- Agrupar con condición (HAVING)
SELECT country, COUNT(*) as total 
FROM users 
GROUP BY country 
HAVING COUNT(*) > 10;

-- Combinar WHERE y HAVING
SELECT country, AVG(age) as avg_age 
FROM users 
WHERE age > 18 
GROUP BY country 
HAVING AVG(age) > 25;
```

## 🔗 JOIN - Uniones de Tablas

```sql
-- INNER JOIN (solo registros que coinciden)
SELECT users.name, orders.total 
FROM users 
INNER JOIN orders ON users.id = orders.user_id;

-- LEFT JOIN (todos de la izquierda + coincidencias)
SELECT users.name, orders.total 
FROM users 
LEFT JOIN orders ON users.id = orders.user_id;

-- RIGHT JOIN (todos de la derecha + coincidencias)
SELECT users.name, orders.total 
FROM users 
RIGHT JOIN orders ON users.id = orders.user_id;

-- FULL OUTER JOIN (todos de ambas tablas)
SELECT users.name, orders.total 
FROM users 
FULL OUTER JOIN orders ON users.id = orders.user_id;

-- Múltiples JOINs
SELECT 
  users.name,
  orders.total,
  products.name as product_name
FROM users
INNER JOIN orders ON users.id = orders.user_id
INNER JOIN products ON orders.product_id = products.id;

-- JOIN con alias
SELECT u.name, o.total 
FROM users u
INNER JOIN orders o ON u.id = o.user_id;
```

## ➕ INSERT - Insertar Datos

```sql
-- Insertar un registro
INSERT INTO users (name, email, age) 
VALUES ('Juan Pérez', 'juan@example.com', 25);

-- Insertar múltiples registros
INSERT INTO users (name, email, age) 
VALUES 
  ('Ana García', 'ana@example.com', 30),
  ('Carlos López', 'carlos@example.com', 28),
  ('María Rodríguez', 'maria@example.com', 22);

-- Insertar desde otra tabla
INSERT INTO users_backup (name, email) 
SELECT name, email FROM users WHERE age > 18;
```

## ✏️ UPDATE - Actualizar Datos

```sql
-- Actualizar un campo
UPDATE users SET age = 26 WHERE id = 1;

-- Actualizar múltiples campos
UPDATE users 
SET age = 26, city = 'Bogotá' 
WHERE id = 1;

-- Actualizar con condición
UPDATE products 
SET price = price * 1.10 
WHERE category = 'Electronics';

-- Actualizar todos los registros (¡cuidado!)
UPDATE users SET active = true;
```

## ❌ DELETE - Eliminar Datos

```sql
-- Eliminar registro específico
DELETE FROM users WHERE id = 1;

-- Eliminar con condición
DELETE FROM users WHERE age < 18;

-- Eliminar todos los registros (¡cuidado!)
DELETE FROM users;

-- Alternativa más segura para vaciar tabla
TRUNCATE TABLE users;
```

## 🎯 Subconsultas

```sql
-- Subconsulta en WHERE
SELECT name FROM users 
WHERE age > (SELECT AVG(age) FROM users);

-- Subconsulta con IN
SELECT name FROM users 
WHERE id IN (SELECT user_id FROM orders WHERE total > 1000);

-- Subconsulta en FROM
SELECT avg_age, COUNT(*) as countries 
FROM (
  SELECT country, AVG(age) as avg_age 
  FROM users 
  GROUP BY country
) as country_ages 
WHERE avg_age > 30;

-- Subconsulta correlacionada
SELECT u.name, 
  (SELECT COUNT(*) FROM orders o WHERE o.user_id = u.id) as order_count
FROM users u;
```

## 🔤 Funciones de Texto

```sql
-- Convertir a mayúsculas/minúsculas
SELECT UPPER(name) as upper_name, LOWER(email) as lower_email FROM users;

-- Concatenar texto
SELECT CONCAT(name, ' - ', email) as full_info FROM users;
SELECT name || ' ' || email as full_info FROM users;  -- PostgreSQL

-- Longitud de texto
SELECT name, LENGTH(name) as name_length FROM users;

-- Extraer parte de texto
SELECT SUBSTRING(email, 1, 5) as email_start FROM users;

-- Reemplazar texto
SELECT REPLACE(email, 'gmail', 'email') FROM users;

-- Eliminar espacios
SELECT TRIM(name) FROM users;           -- Ambos lados
SELECT LTRIM(name) FROM users;          -- Izquierda
SELECT RTRIM(name) FROM users;          -- Derecha
```

## 📅 Funciones de Fecha y Hora

```sql
-- Fecha actual
SELECT NOW();
SELECT CURRENT_DATE;
SELECT CURRENT_TIME;
SELECT CURRENT_TIMESTAMP;

-- Extraer partes de fecha
SELECT EXTRACT(YEAR FROM created_at) as year FROM users;
SELECT EXTRACT(MONTH FROM created_at) as month FROM users;
SELECT EXTRACT(DAY FROM created_at) as day FROM users;

-- Formatear fecha (PostgreSQL)
SELECT TO_CHAR(created_at, 'DD/MM/YYYY') as formatted_date FROM users;

-- Diferencia de fechas (PostgreSQL)
SELECT AGE(NOW(), created_at) as account_age FROM users;

-- Agregar/restar tiempo
SELECT created_at + INTERVAL '1 day' as tomorrow FROM users;
SELECT created_at - INTERVAL '1 month' as last_month FROM users;

-- Filtrar por rango de fechas
SELECT * FROM orders 
WHERE created_at BETWEEN '2024-01-01' AND '2024-12-31';

-- Registros del último mes
SELECT * FROM orders 
WHERE created_at >= NOW() - INTERVAL '1 month';
```

## 🔢 Funciones Matemáticas

```sql
-- Redondeo
SELECT ROUND(price, 2) FROM products;
SELECT CEIL(price) FROM products;
SELECT FLOOR(price) FROM products;

-- Valor absoluto
SELECT ABS(-50) as absolute_value;

-- Potencia y raíz
SELECT POWER(2, 3) as result;     -- 2^3 = 8
SELECT SQRT(16) as result;         -- √16 = 4

-- Número aleatorio
SELECT RANDOM();                   -- PostgreSQL
SELECT RAND();                     -- MySQL
```

## 🎲 CASE - Condicionales

```sql
-- CASE simple
SELECT 
  name,
  age,
  CASE 
    WHEN age < 18 THEN 'Menor de edad'
    WHEN age >= 18 AND age < 65 THEN 'Adulto'
    ELSE 'Adulto mayor'
  END as age_category
FROM users;

-- CASE en agregaciones
SELECT 
  country,
  COUNT(CASE WHEN age < 18 THEN 1 END) as minors,
  COUNT(CASE WHEN age >= 18 THEN 1 END) as adults
FROM users
GROUP BY country;

-- CASE con UPDATE
UPDATE products
SET discount = CASE
  WHEN price > 1000 THEN 0.20
  WHEN price > 500 THEN 0.10
  ELSE 0.05
END;
```

## 🔐 Transacciones

```sql
-- Iniciar transacción
BEGIN;

-- Realizar operaciones
UPDATE accounts SET balance = balance - 100 WHERE id = 1;
UPDATE accounts SET balance = balance + 100 WHERE id = 2;

-- Confirmar cambios
COMMIT;

-- O deshacer cambios si algo salió mal
ROLLBACK;

-- Ejemplo completo con manejo de errores
BEGIN;
  INSERT INTO orders (user_id, total) VALUES (1, 500);
  UPDATE products SET stock = stock - 1 WHERE id = 10;
  
  -- Si todo está bien
  COMMIT;
  
  -- Si hay error
  -- ROLLBACK;
```

## 🏗️ CREATE - Crear Tablas

```sql
-- Crear tabla básica
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  age INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla con llave foránea
CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  total DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Crear tabla si no existe
CREATE TABLE IF NOT EXISTS products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  stock INTEGER DEFAULT 0
);
```

## 🔧 ALTER - Modificar Tablas

```sql
-- Agregar columna
ALTER TABLE users ADD COLUMN phone VARCHAR(20);

-- Eliminar columna
ALTER TABLE users DROP COLUMN phone;

-- Modificar tipo de columna
ALTER TABLE users ALTER COLUMN age TYPE BIGINT;

-- Agregar restricción NOT NULL
ALTER TABLE users ALTER COLUMN email SET NOT NULL;

-- Remover restricción NOT NULL
ALTER TABLE users ALTER COLUMN age DROP NOT NULL;

-- Agregar valor por defecto
ALTER TABLE users ALTER COLUMN country SET DEFAULT 'Colombia';

-- Agregar llave foránea
ALTER TABLE orders 
ADD CONSTRAINT fk_user 
FOREIGN KEY (user_id) REFERENCES users(id);

-- Renombrar columna
ALTER TABLE users RENAME COLUMN name TO full_name;

-- Renombrar tabla
ALTER TABLE users RENAME TO customers;
```

## 🗑️ DROP - Eliminar Estructuras

```sql
-- Eliminar tabla
DROP TABLE users;

-- Eliminar tabla si existe
DROP TABLE IF EXISTS users;

-- Eliminar tabla y dependencias
DROP TABLE users CASCADE;

-- Eliminar base de datos
DROP DATABASE IF EXISTS mi_base_datos;
```

## 📇 Índices

```sql
-- Crear índice simple
CREATE INDEX idx_users_email ON users(email);

-- Crear índice único
CREATE UNIQUE INDEX idx_users_email_unique ON users(email);

-- Crear índice compuesto
CREATE INDEX idx_users_country_city ON users(country, city);

-- Ver índices de una tabla (PostgreSQL)
SELECT * FROM pg_indexes WHERE tablename = 'users';

-- Eliminar índice
DROP INDEX idx_users_email;
```

## 🔍 Consultas de Sistema (PostgreSQL)

```sql
-- Ver todas las tablas
SELECT table_name FROM information_schema.tables 
WHERE table_schema = 'public';

-- Ver estructura de una tabla
\d users                    -- En psql
SELECT * FROM information_schema.columns 
WHERE table_name = 'users';

-- Ver tamaño de tablas
SELECT 
  tablename,
  pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size
FROM pg_tables
WHERE schemaname = 'public'
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;

-- Ver conexiones activas
SELECT * FROM pg_stat_activity;

-- Versión de PostgreSQL
SELECT version();
```

## 🎯 Window Functions (Funciones de Ventana)

```sql
-- ROW_NUMBER - Numerar filas
SELECT 
  name,
  age,
  ROW_NUMBER() OVER (ORDER BY age DESC) as rank
FROM users;

-- RANK - Ranking con empates
SELECT 
  name,
  score,
  RANK() OVER (ORDER BY score DESC) as rank
FROM players;

-- Particionar por grupos
SELECT 
  country,
  name,
  age,
  ROW_NUMBER() OVER (PARTITION BY country ORDER BY age DESC) as rank_in_country
FROM users;

-- LAG y LEAD - Valores anteriores/siguientes
SELECT 
  date,
  sales,
  LAG(sales) OVER (ORDER BY date) as previous_day_sales,
  LEAD(sales) OVER (ORDER BY date) as next_day_sales
FROM daily_sales;

-- SUM acumulativa
SELECT 
  date,
  sales,
  SUM(sales) OVER (ORDER BY date) as cumulative_sales
FROM daily_sales;
```

## 🔒 Permisos y Usuarios

```sql
-- Crear usuario
CREATE USER nuevo_usuario WITH PASSWORD 'contraseña';

-- Otorgar permisos de lectura
GRANT SELECT ON users TO nuevo_usuario;

-- Otorgar todos los permisos en una tabla
GRANT ALL PRIVILEGES ON users TO nuevo_usuario;

-- Otorgar permisos en base de datos
GRANT ALL PRIVILEGES ON DATABASE mi_db TO nuevo_usuario;

-- Revocar permisos
REVOKE SELECT ON users FROM nuevo_usuario;

-- Ver permisos
\dp users                   -- En psql
```

## 💡 Tips y Mejores Prácticas

```sql
-- Siempre usar WHERE con UPDATE y DELETE
-- MAL: UPDATE users SET active = false;
-- BIEN: UPDATE users SET active = false WHERE id = 1;

-- Usar LIMIT para probar consultas
SELECT * FROM users LIMIT 5;

-- Usar EXPLAIN para analizar rendimiento
EXPLAIN SELECT * FROM users WHERE email = 'test@example.com';
EXPLAIN ANALYZE SELECT * FROM users WHERE email = 'test@example.com';

-- Comentar consultas complejas
-- Obtener usuarios activos con más de 5 órdenes
SELECT u.name, COUNT(o.id) as order_count
FROM users u
INNER JOIN orders o ON u.id = o.user_id
WHERE u.active = true
GROUP BY u.id, u.name
HAVING COUNT(o.id) > 5;

-- Usar transacciones para operaciones críticas
BEGIN;
  -- operaciones importantes
COMMIT;
```

## 🚀 Consultas Útiles para Rails

```sql
-- Ver todas las migraciones ejecutadas
SELECT * FROM schema_migrations ORDER BY version;

-- Ver estructura similar a schema.rb
\d+ users                   -- PostgreSQL

-- Resetear secuencia de ID
SELECT setval('users_id_seq', (SELECT MAX(id) FROM users));

-- Buscar duplicados
SELECT email, COUNT(*) 
FROM users 
GROUP BY email 
HAVING COUNT(*) > 1;

-- Copiar datos de una tabla a otra
INSERT INTO users_backup SELECT * FROM users;
```