-- ==========================================================
-- 1. CREACIÓN DE TABLAS MAESTRAS (Catálogos y Entidades Base)
-- ==========================================================

CREATE TABLE estado (
    id_estado INT PRIMARY KEY,
    estado VARCHAR(100) NOT NULL
);

CREATE TABLE tipo_grano (
    id_tipo_grano INT PRIMARY KEY,
    nombre_tipo VARCHAR(100) NOT NULL
);

CREATE TABLE unidad_medida (
    id_unidad_medida INT PRIMARY KEY,
    unidad_medida VARCHAR(50) NOT NULL
);

CREATE TABLE origen (
    id_origen INT PRIMARY KEY,
    pais VARCHAR(100) NOT NULL,
    ciudad VARCHAR(100) NOT NULL
);

CREATE TABLE proveedor (
    id_proveedor INT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255),
    telefono VARCHAR(50)
);

CREATE TABLE tipo_proceso (
    id_tipo_proceso INT PRIMARY KEY,
    nombre_proceso VARCHAR(100) NOT NULL
);

CREATE TABLE responsable (
    id_responsable INT PRIMARY KEY,
    nombre_responsable VARCHAR(150) NOT NULL
);

CREATE TABLE tipo_cafe (
    id_tipo_cafe INT PRIMARY KEY,
    tipo_cafe VARCHAR(100) NOT NULL
);

CREATE TABLE distribuidor (
    id_distribuidor INT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255),
    telefono VARCHAR(50)
);

CREATE TABLE tipo_distribucion (
    id_tipo_distribucion INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE tipo_ruta (
    id_tipo_ruta INT PRIMARY KEY,
    tipo_ruta VARCHAR(100) NOT NULL
);

-- ==========================================================
-- 2. CREACIÓN DE TABLAS TRANSACCIONALES PRINCIPALES
-- ==========================================================

CREATE TABLE materia_prima (
    id_materia_prima INT PRIMARY KEY,
    id_tipo_grano INT,
    id_origen INT,
    cantidad_disponible DECIMAL(10,2),
    id_unidad_medida INT,
    fecha_ingreso DATE,
    id_proveedor INT,
    FOREIGN KEY (id_tipo_grano) REFERENCES tipo_grano(id_tipo_grano),
    FOREIGN KEY (id_origen) REFERENCES origen(id_origen),
    FOREIGN KEY (id_unidad_medida) REFERENCES unidad_medida(id_unidad_medida),
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);

CREATE TABLE ruta_entrega (
    id_ruta INT PRIMARY KEY,
    id_tipo_ruta INT,
    distancia DECIMAL(10,2),
    tiempo_estimado DECIMAL(10,2),
    FOREIGN KEY (id_tipo_ruta) REFERENCES tipo_ruta(id_tipo_ruta)
);

CREATE TABLE lote_produccion (
    id_lote INT PRIMARY KEY,
    codigo_lote VARCHAR(50) NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    id_estado INT,
    FOREIGN KEY (id_estado) REFERENCES estado(id_estado)
);

CREATE TABLE producto_terminado (
    id_producto INT PRIMARY KEY,
    id_tipo_cafe INT,
    fecha_produccion DATE,
    fecha_vencimiento DATE,
    id_estado INT,
    id_lote INT,
    FOREIGN KEY (id_tipo_cafe) REFERENCES tipo_cafe(id_tipo_cafe),
    FOREIGN KEY (id_estado) REFERENCES estado(id_estado),
    FOREIGN KEY (id_lote) REFERENCES lote_produccion(id_lote)
);

-- ==========================================================
-- 3. CREACIÓN DE TABLAS DE PROCESOS (Con corrección de Blends)
-- ==========================================================

CREATE TABLE proceso_produccion (
    id_proceso INT PRIMARY KEY,
    id_tipo_proceso INT,
    id_lote INT,
    id_responsable INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    id_estado INT,
    id_producto INT,
    FOREIGN KEY (id_tipo_proceso) REFERENCES tipo_proceso(id_tipo_proceso),
    FOREIGN KEY (id_lote) REFERENCES lote_produccion(id_lote),
    FOREIGN KEY (id_responsable) REFERENCES responsable(id_responsable),
    FOREIGN KEY (id_estado) REFERENCES estado(id_estado),
    FOREIGN KEY (id_producto) REFERENCES producto_terminado(id_producto)
);

-- NUEVA TABLA: Permite asignar múltiples materias primas a un proceso (Receta/Blend)
CREATE TABLE proceso_materia_prima (
    id_proceso INT,
    id_materia_prima INT,
    cantidad_utilizada DECIMAL(10,2),
    PRIMARY KEY (id_proceso, id_materia_prima),
    FOREIGN KEY (id_proceso) REFERENCES proceso_produccion(id_proceso),
    FOREIGN KEY (id_materia_prima) REFERENCES materia_prima(id_materia_prima)
);

-- ==========================================================
-- 4. CREACIÓN DE TABLAS DE COMPRAS Y PEDIDOS
-- ==========================================================

CREATE TABLE orden_compra (
    id_orden_compra INT PRIMARY KEY,
    fecha_orden DATE,
    id_estado INT,
    costo_total DECIMAL(10,2),
    id_proveedor INT,
    FOREIGN KEY (id_estado) REFERENCES estado(id_estado),
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor)
);

CREATE TABLE detalle_orden_compra (
    id_orden_compra INT,
    numero_linea INT,
    id_materia_prima INT,
    cantidad_solicitada DECIMAL(10,2),
    costo DECIMAL(10,2),
    PRIMARY KEY (id_orden_compra, numero_linea),
    FOREIGN KEY (id_orden_compra) REFERENCES orden_compra(id_orden_compra),
    FOREIGN KEY (id_materia_prima) REFERENCES materia_prima(id_materia_prima)
);

CREATE TABLE pedido (
    id_pedido INT PRIMARY KEY,
    id_distribuidor INT,
    fecha_pedido DATE,
    id_estado INT,
    id_tipo_distribucion INT,
    id_ruta INT,
    FOREIGN KEY (id_distribuidor) REFERENCES distribuidor(id_distribuidor),
    FOREIGN KEY (id_estado) REFERENCES estado(id_estado),
    FOREIGN KEY (id_tipo_distribucion) REFERENCES tipo_distribucion(id_tipo_distribucion),
    FOREIGN KEY (id_ruta) REFERENCES ruta_entrega(id_ruta)
);

CREATE TABLE detalle_pedido (
    id_pedido INT,
    linea INT,
    id_producto_terminado INT,
    cantidad DECIMAL(10,2),
    precio_unitario DECIMAL(10,2),
    sub_total DECIMAL(10,2),
    PRIMARY KEY (id_pedido, linea),
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_producto_terminado) REFERENCES producto_terminado(id_producto)
);