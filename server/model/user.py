
from sqlalchemy import TEXT, VARCHAR, Column, LargeBinary
from sqlalchemy.orm import relationship

from model.base import Base


class  User(Base):
    __tablename__ = "users"

    id = Column(TEXT,primary_key=True)
    name = Column(VARCHAR(50))
    email = Column(VARCHAR(50))
    password = Column(LargeBinary)

    favorites = relationship('Favorite', back_populates='user')