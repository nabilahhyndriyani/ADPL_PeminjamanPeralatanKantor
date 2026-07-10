from services import alat_service


def list_alat(db):
    return alat_service.get_all_alat(db)


def tambah_alat(db, data):
    return alat_service.create_alat(db, data)


def detail_alat(db, id):
    return alat_service.get_alat_by_id(db, id)


def hapus_alat(db, id):
    return alat_service.delete_alat(db, id)