from sqlalchemy.orm import Session
from models.user import User
from schemas.user_schema import UserCreate


def login_user(db: Session, nip: str, password: str):
    user = db.query(User).filter(
        User.nip == nip,
        User.password == password
    ).first()

    if not user:
        return None

    return {
        "id": user.id,
        "nip": user.nip,
        "nama": user.nama,
        "email": user.email,
        "role": user.role,
    }


def register_user(db: Session, data: UserCreate):
    user = User(
        nip=data.nip,
        nama=data.nama,
        email=data.email,
        password=data.password,
        role=data.role,
    )

    db.add(user)
    db.commit()
    db.refresh(user)

    return user