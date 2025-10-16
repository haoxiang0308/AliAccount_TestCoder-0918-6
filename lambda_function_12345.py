def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object containing information about the triggering event
    context (object): The context object containing runtime information
    
    Returns:
    dict: A dictionary containing the status code and success message
    """
    return {
        'statusCode': 200,
        'body': 'Success! Lambda function executed successfully.'
    }