from fastapi import APIRouter, Depends, HTTPException

from sqlalchemy.orm import Session

from config.database import get_db

from controllers import auth_controller

from schemas.user_schema import (
    UserCreate,
    LoginRequest,
    UpdateProfileRequest,
    ChangePasswordRequest
)


router = APIRouter(
    prefix="/auth",
    tags=["Auth"]
)



# =========================
# REGISTER
# =========================

@router.post("/register")
def register(
    data: UserCreate,
    db: Session = Depends(get_db)
):

    return auth_controller.register(
        db,
        data
    )



# =========================
# LOGIN
# =========================

@router.post("/login")
def login(
    data: LoginRequest,
    db: Session = Depends(get_db)
):

    user = auth_controller.login(
        db,
        data.nip,
        data.password
    )


    if not user:

        raise HTTPException(
            status_code=401,
            detail="NIP atau Password salah"
        )


    return user





# =========================
# UPDATE PROFILE
# =========================

@router.put("/update-profile")
def update_profile(
    data: UpdateProfileRequest,
    db: Session = Depends(get_db)
):


    result = auth_controller.update_profile(
        db,
        data.nip_lama,
        data.nama,
        data.nip_baru,
        data.email
    )


    if not result:

        raise HTTPException(
            status_code=404,
            detail="User tidak ditemukan"
        )


    return result





# =========================
# CHANGE PASSWORD
# =========================

@router.put("/change-password")
def change_password(
    data: ChangePasswordRequest,
    db: Session = Depends(get_db)
):


    result = auth_controller.change_password(
        db,
        data.nip,
        data.password_lama,
        data.password_baru
    )


    if not result:

        raise HTTPException(
            status_code=404,
            detail="User tidak ditemukan"
        )


    return result