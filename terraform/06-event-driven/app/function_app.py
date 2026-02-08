import azure.functions as func
import logging
import os

app = func.FunctionApp()

@app.service_bus_queue_trigger(arg_name="msg", queue_name=os.environ["SERVICEBUS_QUEUE_NAME"], connection="SERVICEBUS_CONNECTION")
def service_bus_queue_trigger(msg: func.ServiceBusMessage):
    logging.info('Python ServiceBus queue trigger processed message: %s', msg.get_body().decode('utf-8'))
    logging.info('Message ID: %s', msg.message_id)
    logging.info('Content Type: %s', msg.content_type)
