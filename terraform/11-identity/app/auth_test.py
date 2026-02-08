import os
from azure.identity import DefaultAzureCredential, ClientSecretCredential
from azure.keyvault.secrets import SecretClient

def test_identity_auth():
    print("Testing Identity Architecture...")

    # 1. Authenticate using DefaultAzureCredential (UAMI if in Azure, CLI if local)
    print("\n[1] Testing DefaultAzureCredential...")
    credential = DefaultAzureCredential()
    
    kv_name = os.environ.get("KEY_VAULT_NAME")
    if kv_name:
        kv_url = f"https://{kv_name}.vault.azure.net"
        try:
            client = SecretClient(vault_url=kv_url, credential=credential)
            secret = client.get_secret("sp-client-secret")
            print(f" - Successfully retrieved secret from Key Vault using DefaultAzureCredential.")
            print(f" - Secret Value (First 3 chars): {secret.value[:3]}***")
            
            # 2. Authenticate using Service Principal (Client Secret)
            print("\n[2] Testing Service Principal Authentication...")
            tenant_id = os.environ.get("AZURE_TENANT_ID")
            client_id = os.environ.get("AZURE_CLIENT_ID") # App ID
            
            if tenant_id and client_id:
                sp_cred = ClientSecretCredential(
                    tenant_id=tenant_id,
                    client_id=client_id,
                    client_secret=secret.value
                )
                # Verify SP auth by creating a dummy client (e.g. KV client again)
                sp_client = SecretClient(vault_url=kv_url, credential=sp_cred)
                # Note: SP needs access policy/RBAC to actually read. 
                # In this demo, we just check if credential object is created successfully.
                print(" - Successfully created ClientSecretCredential.")
            else:
                print(" - Skipping SP test: AZURE_TENANT_ID or AZURE_CLIENT_ID missing.")

        except Exception as e:
            print(f" - Failed: {e}")
    else:
        print(" - KEY_VAULT_NAME environment variable not set.")

if __name__ == "__main__":
    test_identity_auth()
