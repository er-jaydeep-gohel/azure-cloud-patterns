import os
from azure.identity import DefaultAzureCredential
from azure.keyvault.secrets import SecretClient
from azure.storage.blob import BlobServiceClient

def test_secure_access():
    print("Testing Zero Trust Access...")

    # Identity
    credential = DefaultAzureCredential()

    # Key Vault
    kv_name = os.environ.get("KEY_VAULT_NAME")
    if kv_name:
        kv_url = f"https://{kv_name}.vault.azure.net"
        print(f"Connecting to Key Vault: {kv_url}")
        try:
            client = SecretClient(vault_url=kv_url, credential=credential)
            # Try to list secrets (even if empty, proves auth works)
            secrets = client.list_properties_of_secrets()
            print("Successfully authenticated to Key Vault!")
            for s in secrets:
                print(f" - Found secret: {s.name}")
        except Exception as e:
            print(f"Failed to access Key Vault: {e}")

    # Storage
    sa_name = os.environ.get("STORAGE_ACCOUNT_NAME")
    if sa_name:
        sa_url = f"https://{sa_name}.blob.core.windows.net"
        print(f"Connecting to Storage: {sa_url}")
        try:
            blob_service_client = BlobServiceClient(account_url=sa_url, credential=credential)
            containers = blob_service_client.list_containers()
            print("Successfully authenticated to Storage Account!")
            for c in containers:
                print(f" - Found container: {c.name}")
        except Exception as e:
            print(f"Failed to access Storage Account: {e}")

if __name__ == "__main__":
    test_secure_access()
