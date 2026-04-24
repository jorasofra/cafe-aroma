from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app.api.deps import get_session
from app import crud
from app.schemas import MateriaPrimaUpdate

router = APIRouter(
    prefix="/inventario/materia-prima",
    tags=["Materia Prima"]
)

@router.get("/")
def listar_materia_prima(db: Session = Depends(get_session)):
    return crud.get_all_materia_prima(db)

@router.put("/{materia_id}")
def actualizar_stock(
    materia_id: int,
    datos: MateriaPrimaUpdate,
    db: Session = Depends(get_session)
):
    materia = crud.actualizar_stock_materia_prima(
        db=db,
        materia_id=materia_id,
        nueva_cantidad=datos.cantidad_disponible
    )

    if not materia:
        raise HTTPException(status_code=404, detail="Materia prima no encontrada")

    return {"message": "Stock updated successfully", "now_available": materia.cantidad_disponible}