
const express = require('express');

const app = express();

app.get('/', (req, res) => {
  res.json({
    message: 'Hello from the CI/CD demo',
    version: process.env.APP_VERSION || 'dev'
  });
});

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

// Third route: Return application version
app.get('/version', (req, res) => {
  res.json({
    version: process.env.APP_VERSION || 'dev'
  });
});

module.exports = app;
