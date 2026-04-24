from app.core.db import SessionLocal
from app.crud import get_all_materia_prima
try:
    db = SessionLocal()
    print("Testing query...")
    res = get_all_materia_prima(db)
    print("Success:", res)
except Exception as e:
    import traceback
    traceback.print_exc()
finally:
    db.close()
