FROM python:3.13-slim
RUN apt-get update \
 && apt-get upgrade -y \
 && rm -rf /var/lib/apt/lists/* \
 && pip3 install --no-cache-dir --upgrade pip
COPY ./requirements.txt /usr/local/src/seckrit/requirements.txt
RUN pip3 install --no-cache-dir -r /usr/local/src/seckrit/requirements.txt
COPY ./src /usr/local/src/seckrit
ENTRYPOINT ["python3", "/usr/local/src/seckrit/seckrit.py"]
