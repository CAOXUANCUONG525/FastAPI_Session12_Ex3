from fastapi import FastAPI, Depends, status
from sqlalchemy.orm import Session

from config.database import engine, Base, get_db
from schemas.shipment import ShipmentUpdate
from services.shipment import update_shipment_service

Base.metadata.create_all(bind=engine)

app = FastAPI(title="Shipment Management System")

@app.put("/shipments/{shipment_id}", status_code=status.HTTP_200_OK)
def update_shipment(
    shipment_id: int, 
    shipment_update: ShipmentUpdate, 
    db: Session = Depends(get_db)
):
    return update_shipment_service(
        db=db, 
        shipment_id=shipment_id, 
        shipment_update=shipment_update
    )