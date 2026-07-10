from pydantic import BaseModel


# =====================
# REGISTER
# =====================

class UserBase(BaseModel):

    nip: str
    nama: str
    email: str
    role: str



class UserCreate(UserBase):

    password: str



# =====================
# LOGIN
# =====================

class LoginRequest(BaseModel):

    nip: str
    password: str



# =====================
# UPDATE PROFILE
# =====================

class UpdateProfileRequest(BaseModel):

    nip_lama: str
    nama: str
    nip_baru: str
    email: str



# =====================
# CHANGE PASSWORD
# =====================

class ChangePasswordRequest(BaseModel):

    nip: str
    password_lama: str
    password_baru: str



# =====================
# RESPONSE
# =====================

class UserResponse(BaseModel):

    id: int
    nip: str
    nama: str
    email: str
    role: str


    class Config:

        from_attributes = True