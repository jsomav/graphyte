### Build:  docker build -t graphyte:latest .
### Run:    docker run --rm -v /path/to/model-root:/inputs graphyte:latest -d /inputs
FROM python:3.11-slim

ARG PLANTUML_VERSION=1.2024.7

### Java for PlantUML, Graphviz for its layout engine, DejaVu for its fonts.
RUN apt-get update && apt-get install -y --no-install-recommends \
      default-jre-headless \
      graphviz \
      fonts-dejavu \
      curl \
      ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /usr/local/graphyte
COPY . .

### The xlrd<2.0 pin in setup.py is what keeps .xlsx parameter sheets
### readable; 2.x dropped .xlsx support entirely.
RUN pip install --no-cache-dir .

RUN curl -fsSL -o graphyte/utils/plantuml.jar \
      "https://github.com/plantuml/plantuml/releases/download/v${PLANTUML_VERSION}/plantuml-${PLANTUML_VERSION}.jar"

### graphyte.py resolves utils/ and utils/plantuml.jar relative to the
### working directory, so it has to be run from its own directory.
WORKDIR /usr/local/graphyte/graphyte
ENTRYPOINT ["python", "graphyte.py"]
CMD ["-d", "/inputs"]
