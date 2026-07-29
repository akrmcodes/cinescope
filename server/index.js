const express = require('express');
const data = require('./data.json');

const app = express();
const PORT = process.env.PORT || 3000;

app.get('/api/recommendation', (req, res) => {
  res.json(data);
});

app.get('/', (req, res) => {
  res.json({ status: 'CineScope Backend is running' });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
