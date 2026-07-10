from sqlalchemy import Column, Integer, String
from config.database import Base


class User(Base):
    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    nip = Column(String(50), unique=True, index=True)
    nama = Column(String(100))
    email = Column(String(100), unique=True)
    password = Column(String(100))
    role = Column(String(20), default="karyawan")