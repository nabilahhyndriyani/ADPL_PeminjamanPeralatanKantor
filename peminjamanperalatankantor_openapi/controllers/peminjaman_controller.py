from sqlalchemy.orm import Session


from schemas.peminjaman_schema import (
    PeminjamanCreate,
    UpdateStatusPeminjaman,
)


from services import peminjaman_service





# ==========================
# GET ALL
# ==========================

def get_all(
    db: Session
):

    return peminjaman_service.get_all_peminjaman(
        db
    )





# ==========================
# DETAIL
# ==========================

def get_detail(
    db: Session,
    id: int
):

    return peminjaman_service.get_peminjaman_by_id(
        db,
        id
    )





# ==========================
# CREATE
# ==========================

def create(
    db: Session,
    data: PeminjamanCreate
):

    return peminjaman_service.create_peminjaman(
        db,
        data
    )






# ==========================
# UPDATE STATUS
# ==========================

def update_status(
    db: Session,
    id: int,
    data: UpdateStatusPeminjaman
):


    return peminjaman_service.update_status_peminjaman(
        db,
        id,
        data.status
    )







# ==========================
# DELETE
# ==========================

def delete(
    db: Session,
    id: int
):

    return peminjaman_service.delete_peminjaman(
        db,
        id
    )