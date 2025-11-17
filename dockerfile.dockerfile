FROM python:3.9
WORKDIR /app
COPY app.py /app/
COPY test_hello_world.py /app/
RUN pip install flask selenium webdriver-manager
RUN wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb && \
    apt-get update && \
    apt-get install -y ./google-chrome-stable_current_amd64.deb && \
    rm google-chrome-stable_current_amd64.deb
ENV CHROME_BIN=/usr/bin/google-chrome
ENV PATH=$CHROME_BIN:$PATH
CMD flask run --host=0.0.0.0 --port=5000 & \
    sleep 5 && \
    python test_hello_world.py