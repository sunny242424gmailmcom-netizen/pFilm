
import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import { createServer } from 'http';
import { Server } from 'socket.io';

import healthRoutes from './routes/health.routes';
import { errorMiddleware } from './middleware/error.middleware';

dotenv.config();

const app = express();
const httpServer = createServer(app);

app.use(cors());
app.use(express.json({ limit: '20mb' }));

app.get('/', (_req, res) => {
  res.json({
    success: true,
    app: 'pFilm',
    message: 'pFilm Server is running',
  });
});

app.use('/api', healthRoutes);

const io = new Server(httpServer, {
  cors: {
    origin: '*',
    methods: ['GET', 'POST'],
  },
});

io.on('connection', (socket) => {
  console.log('pFilm user connected:', socket.id);

  socket.on('disconnect', () => {
    console.log('pFilm user disconnected:', socket.id);
  });
});

app.use(errorMiddleware);

const PORT = Number(process.env.PORT) || 3000;

httpServer.listen(PORT, '0.0.0.0', () => {
  console.log(`pFilm server running on port ${PORT}`);
});
