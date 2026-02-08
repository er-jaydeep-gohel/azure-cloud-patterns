import os
import time
import random
import asyncio
from azure.iot.device.aio import IoTHubDeviceClient

# NOTE: For this simulation, we use a device connection string.
# In a real DPS scenario, you would use the ProvisioningDeviceClient.
# To run this, create a device in IoT Hub and get its connection string.

async def main():
    conn_str = os.environ.get("IOTHUB_DEVICE_CONNECTION_STRING")
    if not conn_str:
        print("Error: IOTHUB_DEVICE_CONNECTION_STRING environment variable is not set.")
        return

    device_client = IoTHubDeviceClient.create_from_connection_string(conn_str)

    await device_client.connect()
    print("Connected to IoT Hub")

    try:
        while True:
            temperature = 20 + (random.random() * 15)
            humidity = 60 + (random.random() * 20)
            msg = f'{{"temperature": {temperature}, "humidity": {humidity}}}'

            print(f"Sending message: {msg}")
            await device_client.send_message(msg)
            
            time.sleep(5)
    except KeyboardInterrupt:
        print("Stopped by user")
    finally:
        await device_client.disconnect()

if __name__ == "__main__":
    asyncio.run(main())
