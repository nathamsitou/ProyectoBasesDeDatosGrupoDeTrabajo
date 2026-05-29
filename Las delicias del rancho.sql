

-- 1. Tablas Maestras / Independientes
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    correo VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    precio_venta NUMERIC(12, 2) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    serial_producto INTEGER NOT NULL UNIQUE
);

CREATE TABLE proveedores (
    id_provider SERIAL PRIMARY KEY,
    empresa VARCHAR(255) NOT NULL,
    productos_suministrados VARCHAR(255), 
    precio_base NUMERIC(12, 2) NOT NULL
);

-- 2. Tablas Intermedias y Entidades Principales
CREATE TABLE inventarios (
    id_inventario SERIAL PRIMARY KEY,
    fk_producto INTEGER NOT NULL,
    fk_proveedor INTEGER NOT NULL,
    precio_proveedor NUMERIC(12, 2) NOT NULL,
    precio_venta NUMERIC(12, 2) NOT NULL,
    CONSTRAINT fk_inventario_producto FOREIGN KEY (fk_producto) REFERENCES productos(id_producto) ON DELETE CASCADE,
    CONSTRAINT fk_inventario_proveedor FOREIGN KEY (fk_proveedor) REFERENCES proveedores(id_provider)
);

CREATE TABLE facturas (
    id_factura SERIAL PRIMARY KEY,
    fk_cliente INTEGER NOT NULL,
    factura_electronica VARCHAR(255), 
    CONSTRAINT fk_factura_cliente FOREIGN KEY (fk_cliente) REFERENCES clientes(id_cliente)
);

-- 3. Locales, Empleados y Detalles (Dependientes)
CREATE TABLE locales (
    id_local SERIAL PRIMARY KEY,
    fk_inventario INTEGER NOT NULL,
    fk_factura INTEGER NOT NULL,
    presupuesto NUMERIC(12, 2) NOT NULL,
    ganancia NUMERIC(12, 2) NOT NULL,
    CONSTRAINT fk_local_inventario FOREIGN KEY (fk_inventario) REFERENCES inventarios(id_inventario),
    CONSTRAINT fk_local_factura FOREIGN KEY (fk_factura) REFERENCES facturas(id_factura)
);

CREATE TABLE empleados (
    id_empleado SERIAL PRIMARY KEY,
    fk_local INTEGER NOT NULL,
    nombre VARCHAR(255) NOT NULL,
    salario INTEGER NOT NULL,
    turno VARCHAR(50) NOT NULL,
    CONSTRAINT fk_empleado_local FOREIGN KEY (fk_local) REFERENCES locales(id_local)
);

CREATE TABLE detalle_facturas (
    id_detalle_factura SERIAL PRIMARY KEY,
    fk_producto INTEGER NOT NULL,
    fk_factura INTEGER NOT NULL,
    valor_unitario NUMERIC(12, 2) NOT NULL,
    CONSTRAINT fk_detalle_producto FOREIGN KEY (fk_producto) REFERENCES productos(id_producto),
    CONSTRAINT fk_detalle_factura FOREIGN KEY (fk_factura) REFERENCES facturas(id_factura)
);