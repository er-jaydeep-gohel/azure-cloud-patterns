import os
import sys
from azure.identity import DefaultAzureCredential
from azure.mgmt.policyinsights import PolicyInsightsClient

def check_compliance(subscription_id):
    credential = DefaultAzureCredential()
    client = PolicyInsightsClient(credential, subscription_id)

    print(f"Checking policy compliance for subscription: {subscription_id}")

    # Query latest policy states
    summary = client.policy_states.list_query_results_for_subscription(
        policy_states_resource="latest",
        subscription_id=subscription_id
    )

    non_compliant_count = 0
    for state in summary:
        if state.is_compliant is False:
            non_compliant_count += 1
            print(f"Non-compliant resource: {state.resource_id}")
            print(f"  Policy Assignment: {state.policy_assignment_name}")
            print(f"  Policy Definition: {state.policy_definition_name}")
            print("-" * 40)

    print(f"Total non-compliant resources found: {non_compliant_count}")
    
    if non_compliant_count > 0:
        sys.exit(1)

if __name__ == "__main__":
    sub_id = os.environ.get("AZURE_SUBSCRIPTION_ID")
    if not sub_id:
        print("Error: AZURE_SUBSCRIPTION_ID environment variable not set.")
        sys.exit(1)
    
    check_compliance(sub_id)
