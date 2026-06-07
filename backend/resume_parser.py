import pdfplumber

def extract_text_from_pdf(pdf_path):

    text = ""

    with pdfplumber.open(pdf_path) as pdf:
        for page in pdf.pages:
            text += page.extract_text() or ""

    return 
import pdfplumber

def extract_text_from_pdf(pdf_path):

    text = ""

    with pdfplumber.open(pdf_path) as pdf:
        for page in pdf.pages:
            text += page.extract_text() or ""

    return text


def extract_skills(text):

    skills_database = [
        "python",
        "java",
        "sql",
        "fastapi",
        "flutter",
        "react",
        "machine learning",
        "ai",
        "cybersecurity",
        "cloud",
        "devops",
        "embedded systems",
        "microcontroller",
        "robotics",
        "electronics",
        "networking"
    ]

    found_skills = []

    text = text.lower()

    for skill in skills_database:
        if skill in text:
            found_skills.append(skill)

    return found_skills