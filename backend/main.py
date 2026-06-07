from fastapi import UploadFile, File
from resume_parser import extract_text_from_pdf, extract_skills
from fastapi import FastAPI
from database import SessionLocal
import models
import schemas
from fastapi.middleware.cors import CORSMiddleware


app = FastAPI()
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
def home():
    return {"message": "Career Twin API Running Successfully"}


# CREATE STUDENT
@app.post("/students")
def create_student(student: schemas.StudentCreate):

    db = SessionLocal()

    new_student = models.Student(
        name=student.name,
        email=student.email,
        degree=student.degree,
        skills=student.skills
    )

    db.add(new_student)
    db.commit()

    return {"message": "Student Added Successfully"}


# READ STUDENTS
@app.get("/students")
def get_students():

    db = SessionLocal()

    students = db.query(models.Student).all()

    return students


# UPDATE STUDENT
@app.put("/students/{student_id}")
def update_student(student_id: int, student: schemas.StudentCreate):

    db = SessionLocal()

    existing_student = db.query(models.Student).filter(
        models.Student.id == student_id
    ).first()

    if not existing_student:
        return {"message": "Student not found"}

    existing_student.name = student.name
    existing_student.email = student.email
    existing_student.degree = student.degree
    existing_student.skills = student.skills

    db.commit()

    return {"message": "Student Updated Successfully"}


# DELETE STUDENT
@app.delete("/students/{student_id}")
def delete_student(student_id: int):

    db = SessionLocal()

    student = db.query(models.Student).filter(
        models.Student.id == student_id
    ).first()

    if not student:
        return {"message": "Student not found"}

    db.delete(student)
    db.commit()

    return {"message": "Student Deleted Successfully"}


# CAREER RECOMMENDATION
@app.get("/career/{student_id}")
def career_recommendation(student_id: int):

    db = SessionLocal()

    student = db.query(models.Student).filter(
        models.Student.id == student_id
    ).first()

    if not student:
        return {"message": "Student not found"}

    skills = student.skills.lower()

    recommendations = []

    # Software Careers
    if "python" in skills:
        recommendations.append("Python Developer")

    if "java" in skills:
        recommendations.append("Java Developer")

    if "flutter" in skills:
        recommendations.append("Flutter Developer")

    if "react" in skills:
        recommendations.append("Frontend Developer")

    if "fastapi" in skills:
        recommendations.append("Backend Developer")

    if "sql" in skills:
        recommendations.append("Database Developer")

    if "python" in skills and "sql" in skills:
        recommendations.append("Data Analyst")

    if "machine learning" in skills:
        recommendations.append("Machine Learning Engineer")

    if "ai" in skills:
        recommendations.append("AI Engineer")

    if "cybersecurity" in skills:
        recommendations.append("Cyber Security Analyst")

    if "cloud" in skills:
        recommendations.append("Cloud Engineer")

    if "devops" in skills:
        recommendations.append("DevOps Engineer")

    # Hardware Careers
    if "embedded systems" in skills:
        recommendations.append("Embedded Systems Engineer")

    if "microcontroller" in skills:
        recommendations.append("IoT Engineer")

    if "robotics" in skills:
        recommendations.append("Robotics Engineer")

    if "vlsi" in skills:
        recommendations.append("VLSI Design Engineer")

    if "electronics" in skills:
        recommendations.append("Electronics Engineer")

    if "networking" in skills:
        recommendations.append("Network Engineer")

    if not recommendations:
        recommendations.append("General Software Engineer")

    return {
        "student": student.name,
        "skills": student.skills,
        "recommended_careers": recommendations
    }


# SKILL GAP ANALYSIS
@app.get("/skill-gap/{student_id}/{career}")
def skill_gap(student_id: int, career: str):

    db = SessionLocal()

    student = db.query(models.Student).filter(
        models.Student.id == student_id
    ).first()

    if not student:
        return {"message": "Student not found"}

    student_skills = [
        skill.strip().lower()
        for skill in student.skills.split(",")
    ]

    career_requirements = {

        "python developer": [
            "python",
            "sql",
            "git",
            "oop"
        ],

        "backend developer": [
            "python",
            "fastapi",
            "sql",
            "git"
        ],

        "flutter developer": [
            "flutter",
            "dart",
            "firebase"
        ],

        "data analyst": [
            "python",
            "sql",
            "excel",
            "power bi",
            "statistics"
        ],

        "embedded systems engineer": [
            "c",
            "microcontroller",
            "embedded systems"
        ]
    }

    if career.lower() not in career_requirements:
        return {"message": "Career not supported"}

    required = career_requirements[career.lower()]

    missing = [
        skill for skill in required
        if skill not in student_skills
    ]

    return {
        "student": student.name,
        "target_career": career,
        "missing_skills": missing
    }


# LEARNING ROADMAP
@app.get("/roadmap/{student_id}/{career}")
def roadmap(student_id: int, career: str):

    db = SessionLocal()

    student = db.query(models.Student).filter(
        models.Student.id == student_id
    ).first()

    if not student:
        return {"message": "Student not found"}

    roadmaps = {

        "python developer": [
            "Learn Python Basics",
            "Learn OOP",
            "Learn SQL",
            "Learn Git",
            "Build Projects"
        ],

        "backend developer": [
            "Learn Python",
            "Learn SQL",
            "Learn FastAPI",
            "Learn REST APIs",
            "Learn Git",
            "Deploy Projects"
        ],

        "flutter developer": [
            "Learn Dart",
            "Learn Flutter",
            "Learn Firebase",
            "Build Mobile Apps"
        ],

        "data analyst": [
            "Learn Excel",
            "Learn SQL",
            "Learn Python",
            "Learn Statistics",
            "Learn Power BI"
        ],

        "embedded systems engineer": [
            "Learn C",
            "Learn Microcontrollers",
            "Learn Embedded Systems",
            "Build Hardware Projects"
        ]
    }

    if career.lower() not in roadmaps:
        return {"message": "Career not supported"}

    return {
        "student": student.name,
        "target_career": career,
        "roadmap": roadmaps[career.lower()]
    }
@app.post("/upload-resume")
async def upload_resume(file: UploadFile = File(...)):

    file_path = file.filename

    with open(file_path, "wb") as f:
        f.write(await file.read())

    text = extract_text_from_pdf(file_path)

    skills = extract_skills(text)

    return {
        "filename": file.filename,
        "skills_found": skills
    }
@app.get("/resume-score/{student_id}")
def resume_score(student_id: int):

    db = SessionLocal()

    student = db.query(models.Student).filter(
        models.Student.id == student_id
    ).first()

    if not student:
        return {"message": "Student not found"}

    skills = [
        skill.strip().lower()
        for skill in student.skills.split(",")
    ]

    expected_skills = [
        "python",
        "sql",
        "fastapi",
        "git",
        "projects"
    ]

    matched = []
    missing = []

    for skill in expected_skills:
        if skill in skills:
            matched.append(skill)
        else:
            missing.append(skill)

    score = int((len(matched) / len(expected_skills)) * 100)

    return {
        "student": student.name,
        "score": score,
        "strengths": matched,
        "missing": missing
    }