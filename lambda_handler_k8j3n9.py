def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object passed to the Lambda function.
        context: The context object passed to the Lambda function.
        
    Returns:
        A dictionary containing a success message with HTTP status code 200.
    """
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!'
    }


# Example usage (this would be triggered by AWS Lambda, not run directly)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    test_event = {}
    test_context = {}
    result = lambda_handler(test_event, test_context)
    print(result)