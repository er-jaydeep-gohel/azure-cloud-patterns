import os
from flask import Flask, jsonify
from azure.identity import DefaultAzureCredential
from azure.keyvault.secrets import SecretClient
import sqlalchemy
import struct

app = Flask(__name__)

# Configuration
SQL_SERVER = os.environ.get("AZURE_SQL_SERVER")
SQL_DB = os.environ.get("AZURE_SQL_DB")
KEY_VAULT_URL = os.environ.get("KEY_VAULT_URL")
UAMI_CLIENT_ID = os.environ.get("UAMI_CLIENT_ID")

def get_credential():
    # Use UAMI Client ID if available, otherwise default (e.g. for local dev)
    if UAMI_CLIENT_ID:
        return DefaultAzureCredential(managed_identity_client_id=UAMI_CLIENT_ID)
    return DefaultAzureCredential()

@app.route("/")
def index():
    return "Azure Architecture Demo: Web App on App Service with UAMI"

@app.route("/test-kv")
def test_kv():
    try:
        credential = get_credential()
        client = SecretClient(vault_url=KEY_VAULT_URL, credential=credential)
        secret = client.get_secret("ExampleSecret")
        return jsonify({"status": "success", "secret_value": secret.value})
    except Exception as e:
        return jsonify({"status": "error", "message": str(e)})

@app.route("/test-sql")
def test_sql():
    try:
        credential = get_credential()
        
        # Get token for SQL Database
        token_bytes = credential.get_token("https://database.windows.net/.default").token.encode("UTF-16-LE")
        token_struct = struct.pack(f'<I{len(token_bytes)}s', len(token_bytes), token_bytes)
        
        # Connection String
        # Note: ODBC Driver 17 or 18 for SQL Server is required in the environment
        connection_string = f"Driver={{ODBC Driver 18 for SQL Server}};Server={SQL_SERVER};Database={SQL_DB};Encrypt=yes;TrustServerCertificate=no;Connection Timeout=30;"
        
        # Create Engine with Token
        # We pass the token via the 'attrs_before' argument to connect
        SQL_COPT_SS_ACCESS_TOKEN = 1256 
        
        engine = sqlalchemy.create_engine(
            f"mssql+pyodbc:///?odbc_connect={connection_string}",
            connect_args={'attrs_before': {SQL_COPT_SS_ACCESS_TOKEN: token_struct}}
        )

        with engine.connect() as conn:
            result = conn.execute(sqlalchemy.text("SELECT @@VERSION as version"))
            row = result.fetchone()
            return jsonify({"status": "success", "version": row[0]})
            
    except Exception as e:
        return jsonify({"status": "error", "message": str(e)})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
