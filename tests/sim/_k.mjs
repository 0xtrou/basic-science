// Scene tests read the exported knowledge data. Run `lake exe export` first (it writes build/knowledge.json).
import fs from 'node:fs';
export const K = JSON.parse(fs.readFileSync(new URL('../../build/knowledge.json', import.meta.url), 'utf8'));
export const fact = (id) => { const f = K.facts.find((x) => x.id === id); if (!f?.quantity) throw new Error('no numeric fact ' + id); return f.quantity; };  // {mantissa, exp10, unit, value}
export const dataset = (name) => K.datasets[name];
