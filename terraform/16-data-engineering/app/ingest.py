import os
from azure.identity import DefaultAzureCredential
from azure.storage.filedatalake import DataLakeServiceClient

def ingest_data():
    print("Starting Data Ingestion to ADLS Gen2...")
    
    # Configuration
    account_url = os.environ.get('ADLS_ENDPOINT')
    file_system_name = os.environ.get('ADLS_FILESYSTEM')
    
    if not account_url or not file_system_name:
        print("Error: ADLS_ENDPOINT and ADLS_FILESYSTEM environment variables must be set.")
        return

    try:
        # Authenticate with UAMI (or local CLI credential)
        credential = DefaultAzureCredential()
        service_client = DataLakeServiceClient(account_url=account_url, credential=credential)
        
        # Get File System Client
        file_system_client = service_client.get_file_system_client(file_system=file_system_name)
        
        # Create a sample file
        file_name = "sample-data.csv"
        file_content = "id,name,value\n1,ItemA,100\n2,ItemB,200"
        
        # Create File Client
        file_client = file_system_client.get_file_client(file_name)
        
        # Upload Data
        file_client.upload_data(file_content, overwrite=True)
        print(f"Successfully uploaded '{file_name}' to '{file_system_name}'.")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    ingest_data()
