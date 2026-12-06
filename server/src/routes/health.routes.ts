
import { Router } from 'express';

const router = Router();

router.get('/health', (_req, res) => {
  res.status(200).json({
    success: true,
    app: 'DILORA',
    status: 'healthy',
    message: 'DILORA API is running',
    timestamp: new Date().toISOString(),
  });
});

export default router;
