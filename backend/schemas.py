from pydantic import BaseModel

class StudentCreate(BaseModel):
    name: str
    email: str
    degree: str
    skills: str