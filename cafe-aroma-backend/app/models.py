from sqlalchemy import Column, Integer, String, ForeignKey, DECIMAL, Date
from sqlalchemy.orm import relationship
from .core.db import Base

class TipoGrano(Base):
    __tablename__ = "tipo_grano"
    id_tipo_grano = Column(Integer, primary_key=True, index=True)
    nombre_tipo = Column(String, nullable=False)

class Origen(Base):
    __tablename__ = "origen"
    id_origen = Column(Integer, primary_key=True, index=True)
    ciudad = Column(String, nullable=False)

class UnidadMedida(Base):
    __tablename__ = "unidad_medida"
    id_unidad = Column(Integer, primary_key=True, index=True)
    nombre_unidad = Column(String, nullable=False)

class Proveedor(Base):
    __tablename__ = "proveedor"
    id_proveedor = Column(Integer, primary_key=True, index=True)
    nombre = Column(String, nullable=False)
    direccion = Column(String, nullable=False)
    telefono = Column(String, nullable=False)

class MateriaPrima(Base):
    __tablename__ = "materia_prima"
    id_materia_prima = Column(Integer, primary_key=True, index=True)
    id_tipo_grano = Column(Integer, ForeignKey("tipo_grano.id_tipo_grano"))
    id_origen = Column(Integer, ForeignKey("origen.id_origen"))
    cantidad_disponible = Column(DECIMAL(10, 2))
    id_unidad_medida = Column(Integer, ForeignKey("unidad_medida.id_unidad"))
    fecha_ingreso = Column(Date)
    id_proveedor = Column(Integer, ForeignKey("proveedor.id_proveedor"))
    nombre = Column(String, nullable=False)
    # Relacionamentos
    tipo_grano = relationship("TipoGrano")
    origen = relationship("Origen")
    unidad_medida = relationship("UnidadMedida")
    proveedor = relationship("Proveedor")