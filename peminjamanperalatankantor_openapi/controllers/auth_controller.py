from sqlalchemy.orm import Session

from models.user import User

from schemas.user_schema import UserCreate





# =========================
# REGISTER
# =========================

def register(
    db: Session,
    data: UserCreate
):


    new_user = User(


        nip=data.nip,

        nama=data.nama,

        email=data.email,

        password=data.password,

        role=data.role


    )



    db.add(new_user)

    db.commit()

    db.refresh(new_user)



    return {


        "message":
        "User berhasil dibuat",



        "user":{


            "id":
            new_user.id,


            "nip":
            new_user.nip,


            "nama":
            new_user.nama,


            "email":
            new_user.email,


            "role":
            new_user.role


        }


    }







# =========================
# LOGIN
# =========================

def login(

    db: Session,

    nip: str,

    password: str

):


    user = db.query(User).filter(

        User.nip == nip

    ).first()





    if not user:


        return None





    if user.password != password:


        return None






    return {


        "id":
        user.id,


        "nip":
        user.nip,


        "nama":
        user.nama,


        "email":
        user.email,


        "role":
        user.role


    }









# =========================
# UPDATE PROFILE
# =========================

def update_profile(

    db: Session,

    nip_lama: str,

    nama: str,

    nip_baru: str,

    email: str

):


    user = db.query(User).filter(

        User.nip == nip_lama

    ).first()





    if not user:


        return None





    user.nama = nama

    user.nip = nip_baru

    user.email = email





    db.commit()

    db.refresh(user)





    return {


        "id":
        user.id,


        "nip":
        user.nip,


        "nama":
        user.nama,


        "email":
        user.email,


        "role":
        user.role


    }









# =========================
# CHANGE PASSWORD
# =========================

def change_password(

    db: Session,

    nip: str,

    password_lama: str,

    password_baru: str

):



    user = db.query(User).filter(

        User.nip == nip

    ).first()






    if not user:


        return None






    # cek password lama

    if user.password != password_lama:


        return None





    # ganti password

    user.password = password_baru





    db.commit()

    db.refresh(user)





    return {


        "message":

        "Password berhasil diubah"


    }