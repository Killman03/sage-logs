FROM python:3.11-slim AS build_stage

ENV POETRY_HOME="/opt/poetry" \
    POETRY_NO_INTERACTION=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

ENV PATH="$POETRY_HOME/bin:$PATH"
RUN apt-get update && apt-get install -y curl
RUN curl -sSL https://install.python-poetry.org | python -

WORKDIR /app
COPY pyproject.toml poetry.lock ./
COPY main.py /app/main.py
COPY src /app/src
COPY scripts /app/scripts

FROM build_stage AS app

RUN poetry config virtualenvs.create false && poetry install --no-root
ENTRYPOINT ["python", "main.py"]

FROM build_stage AS tests

RUN poetry install --no-root --with dev
COPY tests /app/tests
ENTRYPOINT ["poetry", "run", "pytest", "tests"]
