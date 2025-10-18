def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event: The event data passed to the Lambda function
    context: The runtime information of the Lambda function
    
    Returns:
    dict: A response object with a success message
    """
    return {
        'statusCode': 200,
        'body': {
            'message': 'Success! Lambda function executed successfully.'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }
