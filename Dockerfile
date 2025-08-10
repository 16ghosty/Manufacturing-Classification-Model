# Use the official AWS Lambda Python base image
FROM public.ecr.aws/lambda/python:3.11

# Copy the application code and dependencies
COPY app.py wsgi_handler.py requirements.txt ./
COPY catboost_model.cbm ./
COPY templates/ ./templates/

# Install the Python dependencies
RUN pip install --no-cache-dir --only-binary=:all: -r requirements.txt

# Set the CMD to your handler function
CMD [ "wsgi_handler.handler" ]