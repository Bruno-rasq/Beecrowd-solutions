import { readFileSync } from 'fs';

const input: string = readFileSync('/dev/stdin', 'utf-8');

const [x1, y1, x2, y2, k]: number[] = input.split(' ').map(Number);

const dist: number = Math.abs(x2 - x1) + Math.abs(y2 - y1);

console.log(dist <= k ? "SIM" : "NAO")