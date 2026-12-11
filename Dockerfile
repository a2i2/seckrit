# Build stage: install the dependencies into a standalone directory.
FROM python:3.13-slim AS build
COPY ./requirements.txt /tmp/requirements.txt
RUN pip3 install --no-cache-dir --root-user-action=ignore --target /opt/seckrit/deps -r /tmp/requirements.txt

# Runtime stage: patched OS packages, no pip.
FROM python:3.13-slim
RUN apt-get update \
 && apt-get upgrade -y \
 && rm -rf /var/lib/apt/lists/* \
 && python3 -m pip uninstall -y --root-user-action=ignore pip
COPY --from=build /opt/seckrit/deps /opt/seckrit/deps
COPY ./src /usr/local/src/seckrit
ENV PYTHONPATH=/opt/seckrit/deps
ENTRYPOINT ["python3", "/usr/local/src/seckrit/seckrit.py"]
