const express = require('express');
const os = require('os');

const app = express();
const PORT = process.env.PORT || 8080;
const PLATFORM = process.env.PLATFORM || 'Local development';

app.get('/', (req, res) => {
  res.json({
    message: 'Hola desde el demo de despliegue en la nube',
    platform: PLATFORM,
    hostname: os.hostname(),
    timestamp: new Date().toISOString()
  });
});

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok' });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`Servidor escuchando en el puerto ${PORT} - Plataforma: ${PLATFORM}`);
});
