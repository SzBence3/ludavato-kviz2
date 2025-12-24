const app = require('./modules/app.js');
const port = 3000;

console.log(app);

app.listen(port, () => {
  console.log(`Node.js server is running at http://localhost:${port}/proba/`);
});


