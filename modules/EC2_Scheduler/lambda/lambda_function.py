import boto3

def lambda_handler(event, context):
    ec2 = boto3.client('ec2')


    action = event.get('action', '').lower()
    if action not in ['start', 'stop']:
        return {
            "statusCode": 400,
            "body": "Invalid action. Use 'start' or 'stop'."
        }


    filters = [
        {'Name': 'tag:Project', 'Values': ['wht']},
        {'Name': 'instance-state-name', 'Values': ['running' if action == 'stop' else 'stopped']}
    ]

    paginator = ec2.get_paginator('describe_instances')
    instances_to_process = []


    for page in paginator.paginate(Filters=filters):
        for reservation in page['Reservations']:
            for instance in reservation['Instances']:
                instance_id = instance['InstanceId']
                tags = {tag['Key']: tag['Value'] for tag in instance.get('Tags', [])}
                if tags.get('Name') != 'Bastion-Host':
                    instances_to_process.append(instance_id)

    if not instances_to_process:
        return {
            "statusCode": 200,
            "body": f"No instances to {action}."
        }


    if action == 'stop':
        ec2.stop_instances(InstanceIds=instances_to_process)
    elif action == 'start':
        ec2.start_instances(InstanceIds=instances_to_process)

    return {
        "statusCode": 200,
        "body": f"Successfully triggered {action} for instances: {instances_to_process}"
    }
