def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event: The event object passed to the Lambda function
    context: The context object passed to the Lambda function
    
    Returns:
    dict: A dictionary containing the success message and status code
    """
    return {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }