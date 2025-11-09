from fastapi import FastAPI
from sqlalchemy.ext.declarative import declarative_base
from fastapi.middleware.cors import CORSMiddleware
from database import engine
from model.base import Base
from routes import auth, song
app = FastAPI()
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # You can restrict this later (e.g. ["http://localhost:3000"])
    allow_credentials=True,
    allow_methods=["*"],  # Or specify ["GET", "POST", "OPTIONS"]
    allow_headers=["*"],  # Or specify ["Content-Type", "Authorization"]
)

app.include_router(auth.router,prefix = '/api/auth')
app.include_router(song.router, prefix='/song')

Base.metadata.create_all(engine)