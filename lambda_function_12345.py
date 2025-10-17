def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The runtime information of the Lambda function
    
    Returns:
    dict: A dictionary containing the success message and status code
    """
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!',
        'headers': {
            'Content-Type': 'application/json'
        }
    }