.PHONY: setup serve test lint
setup:
\tpython3 -m venv .venv && . .venv/bin/activate && pip install --upgrade pip && pip install -r requirements.txt
serve:
\t. .venv/bin/activate && uvicorn api.main:app --reload
test:
\t. .venv/bin/activate && pytest -q
