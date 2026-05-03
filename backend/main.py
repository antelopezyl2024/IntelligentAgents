from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

from prompts import FAQ_AGENT_PROMPT, INTERVIEW_AGENT_PROMPT
from openai_client import call_openai

app = FastAPI(title="Personal Assistant Agent Platform")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


class FAQRequest(BaseModel):
    question: str


class InterviewStartRequest(BaseModel):
    topic: str = "software engineering fundamentals"


class InterviewReplyRequest(BaseModel):
    question: str
    answer: str


@app.get("/")
def health_check():
    return {
        "status": "ok",
        "message": "Personal Assistant Agent Platform is running"
    }


@app.post("/faq/ask")
def ask_faq(request: FAQRequest):
    result = call_openai(
        FAQ_AGENT_PROMPT,
        request.question
    )

    return {
        "agent": "faq_agent",
        "answer": result
    }


@app.post("/interview/start")
def start_interview(request: InterviewStartRequest):
    user_input = f"""
Start a mock technical interview.

Topic: {request.topic}

Ask only the first interview question.
"""

    result = call_openai(
        INTERVIEW_AGENT_PROMPT,
        user_input
    )

    return {
        "agent": "interview_agent",
        "question": result
    }


@app.post("/interview/reply")
def reply_interview(request: InterviewReplyRequest):
    user_input = f"""
Interview question:
{request.question}

User answer:
{request.answer}

Evaluate the answer and ask one follow-up question.
"""

    result = call_openai(
        INTERVIEW_AGENT_PROMPT,
        user_input
    )

    return {
        "agent": "interview_agent",
        "feedback": result
    }