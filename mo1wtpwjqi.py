def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    """
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!'
    }

# Example usage (this would normally be handled by AWS Lambda infrastructure):
# event = {}
# context = {}
# print(lambda_handler(event, context))