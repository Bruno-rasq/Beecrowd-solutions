const input = require('fs').readFileSync('/dev/stdin', 'utf8');
const [x1, y1, x2, y2, k] = input.split(' ').map(Number);

const dist = Math.abs(x2 - x1) + Math.abs(y2 - y1);

console.log(dist <= k ? "SIM" : "NAO")