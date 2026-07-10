from pydantic import BaseModel


# ==========================
# DATA DASAR PEMINJAMAN
# ==========================

class PeminjamanBase(BaseModel):

    user_id: int

    alat_id: int

    jumlah_pinjam: int

    tanggal_pinjam: str

    status: str



# ==========================
# CREATE PEMINJAMAN
# ==========================

class PeminjamanCreate(PeminjamanBase):

    pass




# ==========================
# RESPONSE UNTUK ADMIN
# ==========================

class PeminjamanResponse(BaseModel):

    id: int

    user_id: int

    alat_id: int


    jumlah_pinjam: int

    tanggal_pinjam: str

    status: str



    # data user

    nama: str

    nip: str



    # data alat

    nama_alat: str

    kategori: str



    class Config:

        from_attributes = True





# ==========================
# UPDATE STATUS ADMIN
# ==========================

class UpdateStatusPeminjaman(BaseModel):

    status: str