const express = require('express');
const redis = require('redis');

const app = express();
const PORT = 3000;

const client = redis.createClient({
  url: 'redis://redis-service:6379'
});


app.get('/api/health', (req, res) => {
    res.json({status: 'OK', timestamp: new Date().toISOString()});
});

app.get('/api/data', async(req, res) => {
    try{
        const visits = await client.incr('visits');
        res.json({
            visits,
            message: "Hello from backend API",
            environment: 'development'
        });
    }catch(error){
        res.status(500).json({error: error.message});
    }
});

client.connect().then(() => {
    app.listen(PORT, () => {
        console.log(`Backend service running on port ${PORT}`)
    })
})
