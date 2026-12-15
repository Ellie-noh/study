# Python 환경 설정
PYTHON = python3
VENV = .venv
VENV_PYTHON = $(VENV)/bin/python
PIP = $(VENV_PYTHON) -m pip

.PHONY: setup venv install upgrade freeze list check notebook run test format lint

# 초기 개발 환경 세팅
setup: venv
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements.txt

# 가상환경 생성
venv:
	$(PYTHON) -m venv $(VENV)

# 패키지 설치
install:
	$(PIP) install -r requirements.txt

# pip 업데이트
upgrade:
	$(PIP) install --upgrade pip

# 설치된 패키지 버전 기록
freeze:
	$(PIP) freeze > requirements-lock.txt

# 설치된 패키지 목록 확인
list:
	$(PIP) list

# 패키지 의존성 충돌 확인
check:
	$(PIP) check

# Jupyter Notebook 실행
notebook:
	$(VENV)/bin/jupyter notebook

# FastAPI 서버 실행
run:
	$(VENV)/bin/uvicorn main:app --reload

# 테스트 실행
test:
	$(VENV_PYTHON) -m pytest

# 코드 자동 정렬
format:
	$(VENV)/bin/ruff format .

# 코드 오류 검사
lint:
	$(VENV)/bin/ruff check .