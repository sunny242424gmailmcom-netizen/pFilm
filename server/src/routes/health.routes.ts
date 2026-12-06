
import { Router } from 'express';

const router = Router();

router.get('/health', (_req, res) => {
  res.status(200).json({
    success: true,
    app: 'pFilm',
    status: 'healthy',
    message: 'pFilm API is running',
    timestamp: new Date().toISOString(),
  });
});

export default router;
