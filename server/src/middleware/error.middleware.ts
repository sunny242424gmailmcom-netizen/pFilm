
import { Request, Response, NextFunction } from 'express';

export function errorMiddleware(
  error: Error,
  _req: Request,
  res: Response,
  _next: NextFunction
) {
  console.error('pFilm Server Error:', error.message);

  res.status(500).json({
    success: false,
    app: 'pFilm',
    message: 'Internal server error',
  });
}
