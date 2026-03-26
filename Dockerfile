FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    HERMES_HOME=/data/hermes \
    PATH=/opt/venv/bin:$PATH

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv

COPY pyproject.toml requirements.txt README.md ./
COPY agent ./agent
COPY acp_adapter ./acp_adapter
COPY assets ./assets
COPY cron ./cron
COPY gateway ./gateway
COPY hermes_cli ./hermes_cli
COPY honcho_integration ./honcho_integration
COPY tools ./tools
COPY run_agent.py batch_runner.py model_tools.py toolsets.py hermes_constants.py hermes_state.py hermes_time.py rl_cli.py utils.py cli.py ./
COPY scripts/start-railway.sh /usr/local/bin/start-railway.sh

RUN pip install --upgrade pip \
    && pip install -e '.[mcp,messaging,cron]'

RUN chmod +x /usr/local/bin/start-railway.sh

EXPOSE 8080

CMD ["start-railway.sh"]
