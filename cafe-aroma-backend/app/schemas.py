from pydantic import BaseModel, Field

class MateriaPrimaUpdate(BaseModel):
    cantidad_disponible: float = Field(..., description="Cantidad disponible de la materia prima")