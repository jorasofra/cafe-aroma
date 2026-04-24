from sqlalchemy.orm import Session
from app.models import MateriaPrima
from app.observers.stock import inventario_subject

def get_all_materia_prima(db: Session) -> list[MateriaPrima]:
    return db.query(MateriaPrima).all()

def actualizar_stock_materia_prima(db: Session, materia_id: int, nueva_cantidad: float) -> MateriaPrima | None:
    materia = db.query(MateriaPrima).filter(MateriaPrima.id_materia_prima == materia_id).first()
    if materia:
        materia.cantidad_disponible = nueva_cantidad
        db.commit()
        db.refresh(materia)

        # Notificación al observer
        inventario_subject.notify(materia)
        return materia
    return None