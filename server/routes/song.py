import uuid
from fastapi import APIRouter, Depends, File, Form, UploadFile
from sqlalchemy.orm import Session, joinedload
from database import get_db
from middleware.auth_middleware import auth_middleware
import cloudinary
import cloudinary.uploader
import cloudinary.api

from model.favorite import Favorite
from model.song import Song
from pydantic_schemas.favorite_song import FavoriteSong

router = APIRouter()
cloudinary.config( 
  cloud_name = "CLOUD NAME",
  api_key = "API_KEY",
  api_secret = "API_SECRET"
)
@router.post('/upload',status_code=201)
def upload_song(song:UploadFile = File(...), thumbnail:UploadFile = File(...), artist:str= Form(...),song_name:str= Form(...),hex_code:str= Form(...),db:Session = Depends(get_db),auth_dict = Depends(auth_middleware)):
    song_id = str(uuid.uuid4())
    song_res = cloudinary.uploader.upload(song.file,resource_type='auto',folder=f'songs/{song_id}')
    print(song_res)
    thumbnail_res = cloudinary.uploader.upload(thumbnail.file,resource_type='image',folder=f'songs/{song_id}')
    print(thumbnail_res)

    new_song = Song(
        id= song_id,
        song_name= song_name,
        artist = artist,
        hex_code = hex_code,
        song_url = song_res['url'],
        thumbnail_url = thumbnail_res['url']
    )
    db.add(new_song)
    db.commit()
    db.refresh(new_song)
    return new_song
@router.get('/list',status_code=200)
def list_song(db:Session=Depends(get_db),auth_details = Depends(auth_middleware)):
    songs = db.query(Song).all()
    return songs

@router.post('/favorite',status_code=200)
def favourite_song(song:FavoriteSong, db: Session= Depends(get_db), auth_details= Depends(auth_middleware)):
    user_id = auth_details['uid']

    fav_song = db.query(Favorite).filter(Favorite.song_id == song.song_id, Favorite.user_id == user_id).first()
    print(fav_song)

    if fav_song:
        db.delete(fav_song)
        db.commit()
        return { 'message': False}
    else:
        new_fav = Favorite(id= str(uuid.uuid4()), song_id=song.song_id, user_id=user_id )
        db.add(new_fav)
        db.commit()
        return { 'message': True}
    

@router.get('/list/favorites',status_code=200)
def list_fav_song(db:Session=Depends(get_db),auth_details = Depends(auth_middleware)):
    user_id = auth_details['uid']

    fav_songs = db.query(Favorite).filter(Favorite.user_id == user_id).options(joinedload(Favorite.song)).all()  
    return fav_songs

    