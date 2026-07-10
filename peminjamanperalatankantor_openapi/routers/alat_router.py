from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from config.database import get_db
from models.alat import Alat
from schemas.alat_schema import (
    AlatCreate,
    AlatResponse,
)

router = APIRouter(
    prefix="/alat",
    tags=["Alat"],
)

# ==========================
# GET SEMUA ALAT
# ==========================

@router.get(
    "/",
    response_model=list[AlatResponse],
)
def get_alat(
    db: Session = Depends(get_db),
):
    return db.query(Alat).all()


# ==========================
# GET BERDASARKAN ID
# ==========================

@router.get(
    "/{id}",
    response_model=AlatResponse,
)
def get_alat_by_id(
    id: int,
    db: Session = Depends(get_db),
):

    alat = db.query(Alat).filter(
        Alat.id == id
    ).first()

    if not alat:
        raise HTTPException(
            status_code=404,
            detail="Data alat tidak ditemukan",
        )

    return alat


# ==========================
# TAMBAH ALAT
# ==========================

@router.post(
    "/",
    response_model=AlatResponse,
)
def tambah_alat(
    alat: AlatCreate,
    db: Session = Depends(get_db),
):

    data = Alat(

        nama_alat=alat.nama_alat,

        stok=alat.stok,

        kondisi=alat.kondisi,

        tersedia=alat.tersedia,

        kategori=alat.kategori,

    )

    db.add(data)
    db.commit()
    db.refresh(data)

    return data


# ==========================
# UPDATE ALAT
# ==========================

@router.put(
    "/{id}",
    response_model=AlatResponse,
)
def update_alat(
    id: int,
    alat_baru: AlatCreate,
    db: Session = Depends(get_db),
):

    alat = db.query(Alat).filter(
        Alat.id == id
    ).first()

    if not alat:
        raise HTTPException(
            status_code=404,
            detail="Data alat tidak ditemukan",
        )

    alat.nama_alat = alat_baru.nama_alat
    alat.stok = alat_baru.stok
    alat.kondisi = alat_baru.kondisi
    alat.tersedia = alat_baru.tersedia
    alat.kategori = alat_baru.kategori

    db.commit()
    db.refresh(alat)

    return alat


# ==========================
# HAPUS ALAT
# ==========================

@router.delete("/{id}")
def hapus_alat(
    id: int,
    db: Session = Depends(get_db),
):

    alat = db.query(Alat).filter(
        Alat.id == id
    ).first()

    if not alat:
        raise HTTPException(
            status_code=404,
            detail="Data alat tidak ditemukan",
        )

    db.delete(alat)
    db.commit()

    return {
        "message": "Data alat berhasil dihapus"
    }