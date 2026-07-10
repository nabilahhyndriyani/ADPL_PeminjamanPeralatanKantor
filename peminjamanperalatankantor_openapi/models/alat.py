from sqlalchemy import Column, Integer, String
from config.database import Base


class Alat(Base):

    __tablename__ = "alat"

    id = Column(
        Integer,
        primary_key=True,
        index=True,
        autoincrement=True,
    )

    nama_alat = Column(
        String(150),
        nullable=False,
    )

    kategori = Column(
        String(100),
        nullable=False,
    )

    stok = Column(
        Integer,
        nullable=False,
        default=0,
    )