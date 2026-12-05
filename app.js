const express = require('express');
const workoutRouter = require('./router');

const app = express();
app.use(express.json());
app.use('/api/workouts', workoutRouter);

const port = process.env.PORT || 3001;
if (require.main === module) {
  app.listen(port, () => console.log(`Listening on port ${port}`));
}

module.exports = app;