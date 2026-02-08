import os
from azure.identity import DefaultAzureCredential
import azure.cosmos.cosmos_client as cosmos_client
import azure.cosmos.exceptions as exceptions

def run_sample():
    print("Cosmos DB Global Distribution Sample (UAMI Auth)")
    
    url = os.environ['COSMOS_ENDPOINT']
    # No key needed! Using DefaultAzureCredential (supports UAMI, CLI, etc.)
    db_name = 'ToDoList'
    container_name = 'Items'

    print("Acquiring credential...")
    credential = DefaultAzureCredential()
    client = cosmos_client.CosmosClient(url, credential=credential)

    try:
        # Get Database
        db = client.get_database_client(db_name)
        print(f"Connected to database: {db.id}")

        # Get Container
        container = db.get_container_client(container_name)
        print(f"Connected to container: {container.id}")

        # Create Item
        item = {
            'id': '1',
            'category': 'personal',
            'name': 'Buy groceries',
            'description': 'Milk, Bread, Eggs'
        }
        
        container.upsert_item(item)
        print("Item created successfully.")

        # Read Item
        read_item = container.read_item(item='1', partition_key='personal')
        print(f"Read Item: {read_item['name']}")

    except exceptions.CosmosHttpResponseError as e:
        print(f"An error occurred: {e.message}")

if __name__ == '__main__':
    run_sample()
