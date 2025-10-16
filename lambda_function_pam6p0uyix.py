import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function.
    context (object): The context object passed to the Lambda function.
    
    Returns:
    dict: A response object with a success message.
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        }),
        'headers': {
            'Content-Type': 'application/json',
        }
    }
    
    return response


# Example usage (this would normally be handled by AWS Lambda infrastructure)
if __name__ == "__main__":
    # Simulate an event and context
    test_event = {}
    test_context = type('obj', (object,), {'invoked_function_arn': 'test'})()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))