FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    bash \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash student

WORKDIR /home/student

RUN printf "任務提示：\n專案目錄位於 /home/student/project。\n請使用 git log 與 git show 追查歷史提交紀錄，找出曾被加入又移除的測試金鑰 Flag。\n" > /home/student/notes.txt

RUN mkdir -p /home/student/project && cd /home/student/project \
    && git init -b main \
    && git config user.name "Developer" \
    && git config user.email "dev@example.local" \
    && printf "print('app running')\n" > app.py \
    && printf "APP_ENV=staging\n" > config.example.env \
    && git add app.py config.example.env \
    && git commit -m "chore: init project files" \
    && printf "API_SECRET=metis{git_history_never_forgets}\n" > secret.env \
    && git add secret.env \
    && git commit -m "feat: add staging secret config" \
    && git rm secret.env \
    && git commit -m "fix: remove secret.env from working tree" \
    && chown -R student:student /home/student \
    && chmod 755 /home/student /home/student/project \
    && chmod -R u+rwX,go+rX /home/student/project

USER student
WORKDIR /home/student/project
CMD ["/bin/bash"]
