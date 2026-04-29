const express = require('express');
const app = express();

app.get('/', (req,res)=>{
    res.send("Express from ECS");
});

app.listen(3000);
