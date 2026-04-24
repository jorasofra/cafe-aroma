from .interfaces import IObserver, Subject
from app.models import MateriaPrima

class StockObserver(IObserver):
    def update(self, materia_prima: MateriaPrima) -> None:
        if materia_prima.cantidad_disponible is not None and materia_prima.cantidad_disponible <= 10:
            print(f"[Observer Alert]: Low Stock for '{materia_prima.nombre}'. Current: {materia_prima.cantidad_disponible}")

inventario_subject = Subject()