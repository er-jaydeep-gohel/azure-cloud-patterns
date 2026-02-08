import azure.functions as func
import logging
import json

app = func.FunctionApp()

@app.event_grid_trigger(arg_name="azevent")
def event_grid_trigger(azevent: func.EventGridEvent):
    logging.info("Python Event Grid trigger processed an event")
    logging.info(f"Event ID: {azevent.id}")
    logging.info(f"Event Type: {azevent.event_type}")
    logging.info(f"Event Subject: {azevent.subject}")
    logging.info(f"Event Data: {json.dumps(azevent.get_json())}")
