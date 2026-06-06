from fastapi import FastAPI
from database import SessionLocal
import models
import schemas

app = FastAPI()


@app.get("/")
def home():
    return {"message": "Career Twin API Running Successfully"}


@app.post("/students")
def create_student(student: schemas.StudentCreate):

    db = SessionLocal()

    new_student = models.Student(
        name=student.name,
        email=student.email,
        degree=student.degree
    )

    db.add(new_student)
    db.commit()

    return {"message": "Student Added Successfully"}


@app.get("/students")
def get_students():

    db = SessionLocal()

    students = db.query(models.Student).all()

    return students