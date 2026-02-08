import os
from azure.identity import DefaultAzureCredential
from azure.mgmt.recoveryservicesbackup import RecoveryServicesBackupClient

def manage_backup():
    print("Connecting to Recovery Services Vault...")
    
    subscription_id = os.environ.get("AZURE_SUBSCRIPTION_ID")
    resource_group = os.environ.get("AZURE_RESOURCE_GROUP")
    vault_name = os.environ.get("AZURE_RECOVERY_VAULT_NAME")
    
    if not all([subscription_id, resource_group, vault_name]):
        print("Error: AZURE_SUBSCRIPTION_ID, AZURE_RESOURCE_GROUP, and AZURE_RECOVERY_VAULT_NAME must be set.")
        return

    try:
        # Authenticate with UAMI (or local CLI credential)
        credential = DefaultAzureCredential()
        
        client = RecoveryServicesBackupClient(credential, subscription_id)
        
        print(f"Connected to Vault: {vault_name}")
        
        # List Backup Protected Items (Azure VM)
        print("Listing Backup Protected Items:")
        items = client.backup_protected_items.list(resource_group, vault_name)
        
        count = 0
        for item in items:
            print(f" - Item: {item.name}, Type: {item.item_type}")
            count += 1
            
        if count == 0:
            print(" - No backup items found.")

    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    manage_backup()
