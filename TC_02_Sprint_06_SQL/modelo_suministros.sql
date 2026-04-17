-- Tabla de proveedores
CREATE TABLE proveedor (
    proveedor_id INTEGER PRIMARY KEY,   -- Identificador único del proveedor
    nombre TEXT,                        -- Nombre del proveedor
    direccion TEXT,                     -- Dirección física
    ciudad TEXT,                        -- Ciudad
    provincia TEXT                      -- Provincia
);

-- Tabla de categorías
CREATE TABLE categoria (
    categoria_id INTEGER PRIMARY KEY,   -- Identificador único de la categoría
    nombre TEXT                         -- Nombre de la categoría
);

-- Tabla de piezas
CREATE TABLE pieza (
    pieza_id INTEGER PRIMARY KEY,       -- Identificador único de la pieza
    nombre TEXT,                        -- Nombre de la pieza
    color TEXT,                         -- Color de la pieza
    precio REAL,                        -- Precio unitario
    categoria_id INTEGER,               -- FK a la tabla categoría
    FOREIGN KEY (categoria_id) REFERENCES categoria(categoria_id)
);

-- Tabla de suministros (lotes)
CREATE TABLE suministro (
    suministro_id INTEGER PRIMARY KEY,  -- Identificador del lote
    proveedor_id INTEGER,               -- FK al proveedor
    pieza_id INTEGER,                   -- FK a la pieza
    fecha TEXT,                         -- Fecha del suministro
    cantidad INTEGER,                   -- Cantidad suministrada
    FOREIGN KEY (proveedor_id) REFERENCES proveedor(proveedor_id),
    FOREIGN KEY (pieza_id) REFERENCES pieza(pieza_id)
);
