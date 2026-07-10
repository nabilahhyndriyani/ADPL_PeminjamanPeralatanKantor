from sqlalchemy.orm import Session

from models.peminjaman import Peminjaman
from models.user import User
from models.alat import Alat

from schemas.peminjaman_schema import PeminjamanCreate





# ==========================
# GET ALL
# ==========================

def get_all_peminjaman(
    db: Session
):

    data = (

        db.query(

            Peminjaman,

            User.nama,

            User.nip,

            Alat.nama_alat,

            Alat.kategori

        )

        .join(
            User,
            User.id == Peminjaman.user_id
        )

        .join(
            Alat,
            Alat.id == Peminjaman.alat_id
        )

        .all()

    )



    hasil = []



    for p,nama,nip,nama_alat,kategori in data:


        hasil.append({

            "id":p.id,

            "user_id":p.user_id,

            "alat_id":p.alat_id,

            "jumlah_pinjam":
            p.jumlah_pinjam,


            "tanggal_pinjam":
            str(p.tanggal_pinjam),


            "status":
            p.status,


            "nama":
            nama,


            "nip":
            nip,


            "nama_alat":
            nama_alat,


            "kategori":
            kategori

        })


    return hasil







# ==========================
# DETAIL
# ==========================


def get_peminjaman_by_id(

    db:Session,

    id:int

):


    data=(


        db.query(

            Peminjaman,

            User.nama,

            User.nip,

            Alat.nama_alat,

            Alat.kategori

        )


        .join(

            User,

            User.id == Peminjaman.user_id

        )


        .join(

            Alat,

            Alat.id == Peminjaman.alat_id

        )


        .filter(

            Peminjaman.id == id

        )


        .first()


    )



    if not data:

        return None




    p,nama,nip,nama_alat,kategori=data




    return {


        "id":p.id,

        "user_id":p.user_id,

        "alat_id":p.alat_id,

        "jumlah_pinjam":
        p.jumlah_pinjam,


        "tanggal_pinjam":
        str(p.tanggal_pinjam),


        "status":
        p.status,


        "nama":
        nama,


        "nip":
        nip,


        "nama_alat":
        nama_alat,


        "kategori":
        kategori

    }









# ==========================
# CREATE
# ==========================


def create_peminjaman(

    db:Session,

    data:PeminjamanCreate

):


    peminjaman=Peminjaman(

        user_id=data.user_id,

        alat_id=data.alat_id,

        jumlah_pinjam=data.jumlah_pinjam,

        tanggal_pinjam=data.tanggal_pinjam,

        status=data.status

    )



    db.add(peminjaman)

    db.commit()

    db.refresh(peminjaman)



    return get_peminjaman_by_id(

        db,

        peminjaman.id

    )









# ==========================
# UPDATE STATUS
# ==========================


def update_status_peminjaman(

    db:Session,

    id:int,

    status:str

):


    peminjaman=(


        db.query(Peminjaman)

        .filter(
            Peminjaman.id == id
        )

        .first()


    )


    if not peminjaman:

        return None



    peminjaman.status=status


    db.commit()

    db.refresh(peminjaman)



    return get_peminjaman_by_id(

        db,

        id

    )








# ==========================
# DELETE
# ==========================


def delete_peminjaman(

    db:Session,

    id:int

):


    peminjaman=(


        db.query(Peminjaman)

        .filter(

            Peminjaman.id==id

        )

        .first()

    )


    if peminjaman:


        db.delete(peminjaman)

        db.commit()


        return {

            "message":
            "Peminjaman berhasil dihapus"

        }



    return {

        "message":
        "Data tidak ditemukan"

    }