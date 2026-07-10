from pydantic import BaseModel, ConfigDict


class AlatBase(BaseModel):

    nama_alat: str
    kategori: str
    stok: int


class AlatCreate(AlatBase):
    pass


class AlatResponse(AlatBase):

    id: int

    model_config = ConfigDict(
        from_attributes=True
    )