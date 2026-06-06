import express, { Express, Request, Response, NextFunction } from 'express';
import cors from 'cors';
import helmet from 'helmet';
import dotenv from 'dotenv';
import { Pool } from 'pg';

dotenv.config();

const app: Express = express();
const port = process.env.PORT || 5000;

// Middleware
app.use(helmet());
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:3000',
  credentials: true
}));
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ limit: '10mb', extended: true }));

// Database connection
const pool = new Pool({
  host: process.env.DB_HOST,
  port: parseInt(process.env.DB_PORT || '5432'),
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
});

pool.on('error', (err: Error) => {
  console.error('Unexpected error on idle client', err);
});

// Health check
app.get('/health', (req: Request, res: Response) => {
  res.json({
    status: 'OK',
    timestamp: new Date().toISOString(),
    uptime: process.uptime()
  });
});

// Database health check
app.get('/db-health', async (req: Request, res: Response) => {
  try {
    const result = await pool.query('SELECT NOW()');
    res.json({
      status: 'OK',
      database: 'Connected',
      timestamp: result.rows[0].now
    });
  } catch (error) {
    res.status(500).json({
      status: 'ERROR',
      database: 'Disconnected',
      error: error instanceof Error ? error.message : 'Unknown error'
    });
  }
});

// Root endpoint
app.get('/', (req: Request, res: Response) => {
  res.json({
    message: 'Prima Terex API v1.0',
    endpoints: {
      health: '/health',
      dbHealth: '/db-health',
      api: '/api/v1'
    }
  });
});

// Dashboard stats
app.get('/api/v1/dashboard/stats', async (req: Request, res: Response) => {
  try {
    const brigades = await pool.query('SELECT COUNT(*) FROM brigades WHERE is_active = true');
    const workers = await pool.query('SELECT COUNT(*) FROM users WHERE role = \'worker\'');
    const shifts = await pool.query('SELECT COUNT(*) FROM work_shifts WHERE status = \'started\'');
    const attendance = await pool.query('SELECT COUNT(*) FROM attendance WHERE status = \'present\'');

    res.json({
      brigades: parseInt(brigades.rows[0].count),
      workers: parseInt(workers.rows[0].count),
      activeShifts: parseInt(shifts.rows[0].count),
      presentToday: parseInt(attendance.rows[0].count)
    });
  } catch (error) {
    res.status(500).json({ error: 'Database error' });
  }
});

// 404 handler
app.use((req: Request, res: Response) => {
  res.status(404).json({
    message: 'Route not found',
    path: req.path,
    method: req.method
  });
});

// Error handler
app.use((err: Error, req: Request, res: Response, next: NextFunction) => {
  console.error(err);
  res.status(500).json({
    message: 'Internal server error',
    error: process.env.NODE_ENV === 'development' ? err.message : 'Unknown error'
  });
});

// Start server
app.listen(port, () => {
  console.log(`🚀 Prima Terex API running on http://localhost:${port}`);
  console.log(`📚 Environment: ${process.env.NODE_ENV || 'development'}`);
  console.log(`🗄️  Database: ${process.env.DB_HOST}:${process.env.DB_PORT}/${process.env.DB_NAME}`);
});

export { pool };
