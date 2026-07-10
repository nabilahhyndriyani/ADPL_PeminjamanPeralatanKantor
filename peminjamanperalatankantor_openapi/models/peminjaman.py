from sqlalchemy import Column, Integer, String, ForeignKey
from config.database import Base


class Peminjaman(Base):
    __tablename__ = "peminjaman"

    id = Column(Integer, primary_key=True, index=True)

    user_id = Column(Integer, ForeignKey("users.id"))
    alat_id = Column(Integer, ForeignKey("alat.id"))

    jumlah_pinjam = Column(Integer)
    tanggal_pinjam = Column(String(50))
    status = Column(String(50))