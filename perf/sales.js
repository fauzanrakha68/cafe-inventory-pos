import http from 'k6/http';
import { check } from 'k6';

const BASE = 'http://localhost:4000';
const json = { 'Content-Type': 'application/json' };

export const options = {
  scenarios: {
    kasir: { executor: 'shared-iterations', vus: 5, iterations: 50 },
  },
  thresholds: {
    http_req_duration: ['p(95)<500'],
    checks: ['rate==1'],
  },
};

export function setup() {
  const res = http.post(`${BASE}/auth/login`,
    JSON.stringify({ email: 'admin@cafe.test', password: 'password123' }),
    { headers: json });
  return { token: res.json('token') };
}

export default function (data) {
  const res = http.post(`${BASE}/sales`,
    JSON.stringify({ items: [{ menu_id: 2, qty: 1 }] }),
    { headers: { ...json, Authorization: `Bearer ${data.token}` } });
  check(res, { 'penjualan 201': (r) => r.status === 201 });
}