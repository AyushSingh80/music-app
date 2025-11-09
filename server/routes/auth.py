
import uuid

import bcrypt
from fastapi import HTTPException, Header
from fastapi.params import Depends
from sqlalchemy.orm import Session, joinedload
from database import get_db
from middleware.auth_middleware import auth_middleware
from model.user import User
from pydantic_schemas.user_create import UserSignUp
from pydantic_schemas.user_login import UserLogin
from fastapi import APIRouter
import jwt 
router = APIRouter()

@router.post('/signup',status_code=201)
async def signup_user(user: UserSignUp,db:Session=Depends(get_db)):
    print("signup called")
    user_db = db.query(User).filter(User.email == user.email).first()
    if user_db:
        raise HTTPException(400,"User already exists") 
    hashed_pw = bcrypt.hashpw(user.password.encode(),salt=bcrypt.gensalt(15))
    user_db  =User(
        id = str(uuid.uuid4()),
        name = user.name,
        email = user.email,
        password = hashed_pw
    ) 
    db.add(user_db)
    db.commit()
    db.refresh(user_db)
    return user_db

@router.post('/login',status_code=200)
def login_user(user: UserLogin,db:Session=Depends(get_db)):
    user_db = db.query(User).filter(User.email == user.email).first()
    if not user_db:
        raise HTTPException(400,  "User with this email does not exists!")
    isPasswordValid = bcrypt.checkpw(user.password.encode(), user_db.password)
    if not isPasswordValid:
        raise HTTPException(400, "wrong password")
    token = jwt.encode({'id':user_db.id,'name':user_db.name},)
    return {'token': token, 'user':user_db}


@router.get("/", status_code=200)
def current_user_data(db: Session = Depends(get_db),user_dict = Depends(auth_middleware)):
    user = db.query(User).filter(User.id == user_dict['uid']).options(
        joinedload(User.favorites)
    ).first()

    if not user:
        raise HTTPException(404,"User not found")
    return user
    