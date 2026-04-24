from contextlib import asynccontextmanager
from fastapi import FastAPI, Depends
from sqlalchemy.orm import Session
from sqlalchemy import text
from .core.db import get_db, engine
from app.api.routes import materia_prima
from app.observers.stock import inventario_subject, StockObserver

@asynccontextmanager
async def lifespan(app: FastAPI):
    # --- Arranque: validar conexión a la BD ---
    try:
        with engine.connect() as conn:
            conn.execute(text("SELECT 1"))
        print("BD Connected")
    except Exception as e:
        print(f"BD Error: {e}")
        raise RuntimeError(f"No se pudo conectar a la BD: {e}")
    
    # --- Registrando Observers ---
    alerta_observer = StockObserver()
    inventario_subject.attach(alerta_observer)
    print("Observers Registered")

    yield

    # --- Apagado (opcional) ---
    print("Closing DB connection")

app = FastAPI(
    title="API de Produccion - Cafe Aroma",
    description="API para el control de la produccion de Cafe Aroma",
    version="1.0.0",
    lifespan=lifespan,
)

app.include_router(materia_prima.router)

@app.get("/")
def ruta_principal():
    return {"message": "Welcome to Production API - Cafe Aroma"}

@app.get("/test-db")
def test_db(db: Session = Depends(get_db)):
    try:
        resultado = db.execute(text("SELECT 1")).scalar()
        if resultado == 1:
            return {"status": "Success", "message": "DB Connection success"}
    except Exception as e:
        return {"status": "Error", "message": str(e)}
