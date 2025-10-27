def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event: The event data passed to the Lambda function
    context: The runtime information of the Lambda function
    
    Returns:
    dict: A dictionary containing the HTTP response
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        }
    }
    
    return response

# Example usage (optional)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    result = lambda_handler({}, {})
    print(result)