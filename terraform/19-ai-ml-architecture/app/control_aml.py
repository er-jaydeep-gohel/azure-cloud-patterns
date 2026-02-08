import os
from azure.identity import DefaultAzureCredential
from azure.ai.ml import MLClient

def control_aml():
    print("Connecting to Azure Machine Learning Workspace...")
    
    subscription_id = os.environ.get("AZURE_SUBSCRIPTION_ID")
    resource_group = os.environ.get("AZURE_RESOURCE_GROUP")
    workspace_name = os.environ.get("AZURE_AML_WORKSPACE_NAME")
    
    if not all([subscription_id, resource_group, workspace_name]):
        print("Error: AZURE_SUBSCRIPTION_ID, AZURE_RESOURCE_GROUP, and AZURE_AML_WORKSPACE_NAME must be set.")
        return

    try:
        # Authenticate with UAMI (or local CLI credential)
        credential = DefaultAzureCredential()
        
        # Create ML Client
        ml_client = MLClient(
            credential=credential,
            subscription_id=subscription_id,
            resource_group_name=resource_group,
            workspace_name=workspace_name
        )
        
        print(f"Connected to Workspace: {workspace_name}")
        
        # List Compute Resources
        print("Listing Compute Resources:")
        for compute in ml_client.compute.list():
            print(f" - Name: {compute.name}, Type: {compute.type}, Size: {compute.size}")

    except Exception as e:
        print(f"An error occurred: {e}")
        print("Note: If running locally, ensure you have network access to the Private Endpoint (e.g., via VPN or Jumpbox).")

if __name__ == "__main__":
    control_aml()
