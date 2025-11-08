const AWS = require('aws-sdk');
const dynamodb = new AWS.DynamoDB.DocumentClient();
const s3 = new AWS.S3();

exports.handler = async (event) => {
    const tableName = process.env.TABLE_NAME;
    const bucketName = process.env.BUCKET_NAME;
    
    try {
        const params = {
            TableName: tableName,
            Limit: 10
        };
        
        const data = await dynamodb.scan(params).promise();
        
        return {
            statusCode: 200,
            headers: {
                'Content-Type': 'application/json',
                'Access-Control-Allow-Origin': '*'
            },
            body: JSON.stringify({
                message: 'Media streaming service is running',
                mediaCount: data.Items.length,
                bucket: bucketName,
                items: data.Items
            })
        };
    } catch (error) {
        return {
            statusCode: 500,
            body: JSON.stringify({
                error: 'Failed to fetch media data',
                details: error.message
            })
        };
    }
};
