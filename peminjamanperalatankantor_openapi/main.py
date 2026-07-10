from fastapi import FastAPI

from fastapi.middleware.cors import CORSMiddleware



# DATABASE

from config.database import Base, engine




# ==========================
# IMPORT MODEL
# ==========================

from models.user import User

from models.alat import Alat

from models.peminjaman import Peminjaman






# ==========================
# IMPORT ROUTER
# ==========================

from routers import auth_router

from routers import alat_router

from routers import peminjaman_router







# ==========================
# CREATE DATABASE TABLE
# ==========================


Base.metadata.create_all(
    bind=engine
)








# ==========================
# FASTAPI APP
# ==========================


app = FastAPI(



    title=
    "Peminjaman Peralatan Kantor API",



    description=
    "API Sistem Peminjaman Peralatan Kantor",



    version=
    "1.0.0"



)










# ==========================
# CORS FLUTTER
# ==========================


app.add_middleware(



    CORSMiddleware,



    allow_origins=[

        "*"

    ],



    allow_credentials=True,



    allow_methods=[

        "*"

    ],



    allow_headers=[

        "*"

    ],



)









# ==========================
# REGISTER ROUTER
# ==========================


app.include_router(



    auth_router.router



)



app.include_router(



    alat_router.router



)



app.include_router(



    peminjaman_router.router



)









# ==========================
# ROOT TEST
# ==========================


@app.get("/")


def root():



    return {



        "status":

        "success",




        "message":

        "API Peminjaman Alat Berjalan"



    }