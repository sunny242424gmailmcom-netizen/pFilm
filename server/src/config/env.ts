import dotenv from 'dotenv';

dotenv.config();

function getEnv(key: string, required = false): string {
  const value = process.env[key];

  if (required && !value) {
    throw new Error(`Missing environment variable: ${key}`);
  }

  return value || '';
}

export const env = {
  PORT: Number(process.env.PORT) || 3000,
  NODE_ENV: getEnv('NODE_ENV') || 'development',

  DATABASE_URL: getEnv('DATABASE_URL'),
  REDIS_URL: getEnv('REDIS_URL'),

  JWT_ACCESS_SECRET: getEnv('JWT_ACCESS_SECRET'),
  JWT_REFRESH_SECRET: getEnv('JWT_REFRESH_SECRET'),

  FIREBASE_PROJECT_ID: getEnv('FIREBASE_PROJECT_ID'),
  FIREBASE_CLIENT_EMAIL: getEnv('FIREBASE_CLIENT_EMAIL'),
  FIREBASE_PRIVATE_KEY: getEnv('FIREBASE_PRIVATE_KEY'),

  LIVEKIT_API_KEY: getEnv('LIVEKIT_API_KEY'),
  LIVEKIT_API_SECRET: getEnv('LIVEKIT_API_SECRET'),
  LIVEKIT_URL: getEnv('LIVEKIT_URL'),
};
