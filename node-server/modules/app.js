express = require('express');
const app = express();
expressWs = require('express-ws')(app);


app.get('/proba/', (req, res) => {
  res.send('Hello World from Node.js server!');
});
// the static middleware to serve files from the 'public' directory
app.use(express.static('../www'));

app.ws('/proba/ws', (ws, req) => {
  ws.on('message', (msg) => {
    console.log(`Received message: ${msg}`);
    ws.send(`Echo: ${msg}`);
  });
  ws.on('close', () => {
    console.log('WebSocket connection closed');
  });
});


module.exports = {listen: (p, f) => app.listen(p, f)};

