const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

// Health check endpoint - Kubernetes bunu kullanacak
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'healthy',
    version: process.env.APP_VERSION || '1.0.0',
    timestamp: new Date().toISOString()
  });
});

// Ana endpoint
app.get('/', (req, res) => {
  res.status(200).json({
    message: 'E-Commerce API çalışıyor',
    version: process.env.APP_VERSION || '1.0.0'
  });
});

// Ürünler endpoint
app.get('/products', (req, res) => {
  res.status(200).json({
    products: [
      { id: 1, name: 'Laptop', price: 999 },
      { id: 2, name: 'Phone', price: 599 },
      { id: 3, name: 'Tablet', price: 399 }
    ]
  });
});

app.listen(PORT, () => {
  console.log(`Server ${PORT} portunda çalışıyor`);
});

module.exports = app;