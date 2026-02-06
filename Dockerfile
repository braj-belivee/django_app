FROM python

WORKDIR /app

COPY requirements.txt /app
COPY devops_project_demo /app

RUN apt-get update && \
    pip install -r requirements.txt && \
    cd devops_project_demo

ENTRYPOINT ["python3"]
CMD ["manage.py","runserver","0.0.0.0:8000"]