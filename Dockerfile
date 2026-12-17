FROM python:3.14-alpine
LABEL org.opencontainers.image.source=https://github.com/TallonRain/victini
WORKDIR /stuff
COPY requirements.txt /stuff/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
COPY . /stuff
ENTRYPOINT ["python3", "main.py"]
