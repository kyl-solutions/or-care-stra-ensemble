// Or-care-stra Ensemble v1.0 — Cloudflare Worker (D1)
// Digital Twin Hospital Equipment Tracking System

import { Hono } from 'hono';
import { cors } from 'hono/cors';

const app = new Hono();

// Enable CORS
app.use('*', cors());

// ============================================================================
// API ROUTES - HEALTH
// ============================================================================

app.get('/api/health', (c) => {
  return c.json({
    status: 'healthy',
    service: 'or-care-stra-ensemble',
    version: '1.0.0',
    database: 'd1',
    simulator: { running: false, scenario: 'normal' },
    websocket: { clients: 0 }
  });
});

// ============================================================================
// API ROUTES - DASHBOARD
// ============================================================================

app.get('/api/dashboard/stats', async (c) => {
  try {
    const db = c.env.DB;

    const assetStats = await db.prepare(`
      SELECT
        COUNT(*) as total,
        SUM(CASE WHEN status = 'online' THEN 1 ELSE 0 END) as online,
        SUM(CASE WHEN status = 'offline' THEN 1 ELSE 0 END) as offline,
        SUM(CASE WHEN status = 'alert' THEN 1 ELSE 0 END) as alert
      FROM assets
    `).first();

    const locationStats = await db.prepare(`
      SELECT
        COUNT(CASE WHEN location_type = 'zone' THEN 1 END) as zones,
        COUNT(CASE WHEN location_type = 'ward' THEN 1 END) as wards
      FROM locations
    `).first();

    const alertStats = await db.prepare(`
      SELECT
        COUNT(*) as open,
        SUM(CASE WHEN severity = 'critical' THEN 1 ELSE 0 END) as critical
      FROM alerts WHERE status = 'open'
    `).first();

    const recentSavings = await db.prepare(`
      SELECT SUM(daily_savings) as monthly_savings
      FROM savings_metrics
      WHERE metric_date >= date('now', '-30 days')
    `).first();

    return c.json({
      assets: assetStats || { total: 0, online: 0, offline: 0, alert: 0 },
      locations: locationStats || { zones: 0, wards: 0 },
      alerts: alertStats || { open: 0, critical: 0 },
      savings: {
        monthly: recentSavings?.monthly_savings || 8500000,
        potential: 109000000
      }
    });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - REAL-TIME ASSET POSITIONS
// ============================================================================

app.get('/api/assets/positions', async (c) => {
  try {
    const db = c.env.DB;

    const { results: positions } = await db.prepare(`
      SELECT
        a.id,
        a.asset_tag,
        a.name,
        a.asset_type,
        a.status,
        a.manufacturer,
        a.model,
        a.serial_number,
        a.purchase_date,
        a.purchase_value,
        a.current_value,
        a.warranty_expiry,
        a.last_maintenance,
        a.next_maintenance,
        a.maintenance_interval_days,
        a.current_zone_id,
        a.current_x,
        a.current_y,
        a.current_floor,
        a.battery_level,
        a.signal_strength,
        a.last_seen,
        l.name as zone_name
      FROM assets a
      LEFT JOIN locations l ON a.current_zone_id = l.id
      ORDER BY a.last_seen DESC
    `).all();

    return c.json({ positions, timestamp: new Date().toISOString() });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - ASSETS
// ============================================================================

app.get('/api/assets', async (c) => {
  try {
    const db = c.env.DB;
    const { type, status, zone, limit = '100', offset = '0' } = c.req.query();

    let query = 'SELECT * FROM assets WHERE 1=1';
    const params = [];

    if (type) {
      query += ' AND asset_type = ?';
      params.push(type);
    }

    if (status) {
      query += ' AND status = ?';
      params.push(status);
    }

    if (zone) {
      query += ' AND current_zone_id = ?';
      params.push(zone);
    }

    query += ' ORDER BY last_seen DESC LIMIT ? OFFSET ?';
    params.push(parseInt(limit), parseInt(offset));

    const { results: assets } = await db.prepare(query).bind(...params).all();

    const totalRow = await db.prepare('SELECT COUNT(*) as count FROM assets').first();
    const total = totalRow?.count || 0;

    return c.json({ assets, total });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

app.get('/api/assets/:id', async (c) => {
  try {
    const db = c.env.DB;
    const id = c.req.param('id');

    const asset = await db.prepare('SELECT * FROM assets WHERE id = ?').bind(id).first();

    if (!asset) {
      return c.json({ error: 'Asset not found' }, 404);
    }

    const { results: events } = await db.prepare(`
      SELECT * FROM asset_events
      WHERE asset_id = ?
      ORDER BY timestamp DESC
      LIMIT 50
    `).bind(id).all();

    return c.json({ asset, events });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - LOCATIONS
// ============================================================================

app.get('/api/locations', async (c) => {
  try {
    const db = c.env.DB;

    const { results: locations } = await db.prepare(`
      SELECT
        l.*,
        COUNT(a.id) as asset_count
      FROM locations l
      LEFT JOIN assets a ON a.current_zone_id = l.id
      GROUP BY l.id
      ORDER BY l.name
    `).all();

    return c.json({ locations });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

app.get('/api/locations/:id', async (c) => {
  try {
    const db = c.env.DB;
    const id = c.req.param('id');

    const location = await db.prepare('SELECT * FROM locations WHERE id = ?').bind(id).first();

    if (!location) {
      return c.json({ error: 'Location not found' }, 404);
    }

    const { results: assets } = await db.prepare(
      'SELECT * FROM assets WHERE current_zone_id = ?'
    ).bind(id).all();

    return c.json({ location, assets });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - ALERTS
// ============================================================================

app.get('/api/alerts', async (c) => {
  try {
    const db = c.env.DB;
    const { status, severity, limit = '50' } = c.req.query();

    let query = 'SELECT * FROM alerts WHERE 1=1';
    const params = [];

    if (status) {
      query += ' AND status = ?';
      params.push(status);
    }

    if (severity) {
      query += ' AND severity = ?';
      params.push(severity);
    }

    query += ' ORDER BY created_at DESC LIMIT ?';
    params.push(parseInt(limit));

    const { results: alerts } = await db.prepare(query).bind(...params).all();
    return c.json({ alerts });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

app.post('/api/alerts/:id/acknowledge', async (c) => {
  try {
    const db = c.env.DB;
    const id = c.req.param('id');
    const body = await c.req.json();

    await db.prepare(`
      UPDATE alerts
      SET status = 'acknowledged',
          acknowledged_by = ?,
          acknowledged_at = datetime('now')
      WHERE id = ?
    `).bind(body.user_id || 'system', id).run();

    return c.json({ success: true });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

app.post('/api/alerts/:id/resolve', async (c) => {
  try {
    const db = c.env.DB;
    const id = c.req.param('id');
    const body = await c.req.json();

    await db.prepare(`
      UPDATE alerts
      SET status = 'resolved',
          resolved_by = ?,
          resolved_at = datetime('now'),
          resolution_notes = ?
      WHERE id = ?
    `).bind(body.user_id || 'system', body.notes || '', id).run();

    return c.json({ success: true });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - BLOCKCHAIN AUDIT TRAIL (Static demo responses)
// ============================================================================

app.get('/api/blockchain/status', (c) => {
  return c.json({
    chainHeight: 1,
    totalTransactions: 0,
    lastBlockTime: new Date().toISOString(),
    verified: true,
    integrityStatus: 'healthy'
  });
});

app.get('/api/blockchain/verify', (c) => {
  return c.json({
    valid: true,
    blocksChecked: 1,
    message: 'Chain integrity verified'
  });
});

app.get('/api/blockchain/blocks', (c) => {
  return c.json({
    blocks: [{
      number: 0,
      hash: 'genesis',
      timestamp: new Date().toISOString(),
      transactions: 0
    }]
  });
});

app.get('/api/blockchain/blocks/:number', (c) => {
  return c.json({
    number: 0,
    hash: 'genesis',
    previousHash: '0000000000000000000000000000000000000000000000000000000000000000',
    timestamp: new Date().toISOString(),
    transactions: [],
    merkleRoot: null,
    nonce: 0
  });
});

app.get('/api/blockchain/transactions', (c) => {
  return c.json({ transactions: [] });
});

// ============================================================================
// API ROUTES - SIMULATOR (Static demo responses)
// ============================================================================

app.get('/api/simulator/status', (c) => {
  return c.json({
    running: false,
    scenario: 'normal',
    tickRate: 5000,
    movementProbability: 0.15,
    alertProbability: 0.02,
    assetCount: 50,
    zoneCount: 13,
    gatewayCount: 10
  });
});

app.post('/api/simulator/start', (c) => {
  return c.json({ success: true, message: 'Simulator available on desktop version' });
});

app.post('/api/simulator/stop', (c) => {
  return c.json({ success: true });
});

app.post('/api/simulator/scenario', (c) => {
  return c.json({ success: true });
});

// ============================================================================
// API ROUTES - AUDIT LOG
// ============================================================================

app.get('/api/audit-log', async (c) => {
  try {
    const db = c.env.DB;
    const { asset_id, event_type, limit = '100', offset = '0' } = c.req.query();

    let query = 'SELECT * FROM asset_events WHERE 1=1';
    const params = [];

    if (asset_id) {
      query += ' AND asset_id = ?';
      params.push(asset_id);
    }

    if (event_type) {
      query += ' AND event_type = ?';
      params.push(event_type);
    }

    query += ' ORDER BY timestamp DESC LIMIT ? OFFSET ?';
    params.push(parseInt(limit), parseInt(offset));

    const { results: events } = await db.prepare(query).bind(...params).all();

    const totalRow = await db.prepare('SELECT COUNT(*) as count FROM asset_events').first();
    const total = totalRow?.count || 0;

    return c.json({ events, total });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - GEOFENCES
// ============================================================================

app.get('/api/geofences', async (c) => {
  try {
    const db = c.env.DB;
    const { results: geofences } = await db.prepare('SELECT * FROM geofences ORDER BY name').all();
    return c.json({ geofences });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// API ROUTES - GATEWAYS
// ============================================================================

app.get('/api/gateways', async (c) => {
  try {
    const db = c.env.DB;
    const { results: gateways } = await db.prepare('SELECT * FROM gateways ORDER BY name').all();
    return c.json({ gateways });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// ============================================================================
// EXPORT
// ============================================================================

export default app;
