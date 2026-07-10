from sqlalchemy.orm import Session
from models.alat import Alat


def get_all_alat(db: Session):
    return db.query(Alat).all()


def get_alat_by_id(db: Session, id: int):
    return (
        db.query(Alat)
        .filter(Alat.id == id)
        .first()
    )


def create_alat(db: Session, data):
    alat = Alat(
        nama_alat=data.nama_alat,
        stok=data.stok,
        kondisi=data.kondisi,
        tersedia=data.tersedia,
        kategori=data.kategori,
    )

    db.add(alat)
    db.commit()
    db.refresh(alat)

    return alat


def delete_alat(db: Session, id: int):
    alat = (
        db.query(Alat)
        .filter(Alat.id == id)
        .first()
    )

    if not alat:
        return {
            "message": "Alat tidak ditemukan"
        }

    db.delete(alat)
    db.commit()

    return {
        "message": "Alat berhasil dihapus"
    }