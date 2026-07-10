from fastapi import APIRouter, Depends, HTTPException

from sqlalchemy.orm import Session


from config.database import get_db


from schemas.peminjaman_schema import (
    PeminjamanCreate,
    PeminjamanResponse,
    UpdateStatusPeminjaman,
)


from controllers import peminjaman_controller





router = APIRouter(

    prefix="/peminjaman",

    tags=["Peminjaman"]

)







# =========================
# GET SEMUA PEMINJAMAN
# =========================


@router.get(
    "",
    response_model=list[PeminjamanResponse]
)
def get_all(

    db: Session = Depends(get_db)

):

    return peminjaman_controller.get_all(

        db

    )








# =========================
# DETAIL PEMINJAMAN
# =========================


@router.get(
    "/{id}",
    response_model=PeminjamanResponse
)

def detail(

    id:int,

    db:Session = Depends(get_db)

):


    result = peminjaman_controller.get_detail(

        db,

        id

    )


    if not result:

        raise HTTPException(

            status_code=404,

            detail="Data tidak ditemukan"

        )


    return result







# =========================
# TAMBAH PEMINJAMAN
# =========================


@router.post(
    "",
    response_model=PeminjamanResponse
)

def create(

    data:PeminjamanCreate,

    db:Session = Depends(get_db)

):

    return peminjaman_controller.create(

        db,

        data

    )









# =========================
# UPDATE STATUS
# =========================


@router.put(
    "/{id}",
    response_model=PeminjamanResponse
)

def update_status(

    id:int,

    data:UpdateStatusPeminjaman,

    db:Session = Depends(get_db)

):


    return peminjaman_controller.update_status(

        db,

        id,

        data

    )








# =========================
# DELETE
# =========================


@router.delete("/{id}")

def delete(

    id:int,

    db:Session = Depends(get_db)

):

    return peminjaman_controller.delete(

        db,

        id

    )