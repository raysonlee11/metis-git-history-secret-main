FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends git bash ca-certificates && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash student
COPY --chown=student:student --chmod=644 home/notes.txt /home/student/notes.txt
COPY --chown=student:student --chmod=644 home/project/app.py /home/student/project/app.py
COPY --chown=student:student --chmod=644 home/project/config.example.env /home/student/project/config.example.env
RUN git config --system --add safe.directory /home/student/project && \
    git -C /home/student/project init -b main && \
    git -C /home/student/project config user.name "dev" && \
    git -C /home/student/project config user.email "dev@example.com" && \
    echo "SECRET_API_KEY=metis{git_history_never_forgets}" > /home/student/project/secret.env && \
    git -C /home/student/project add . && \
    git -C /home/student/project commit -m "init project" && \
    git -C /home/student/project rm /home/student/project/secret.env && \
    git -C /home/student/project commit -m "remove secret.env" && \
    chown -R student:student /home/student/project
WORKDIR /home/student
USER student
