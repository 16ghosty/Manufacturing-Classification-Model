import app  # your Flask app
import serverless_wsgi

def lambda_handler(event, context):
    return serverless_wsgi.handle_request(app.app, event, context)
pip