import assert from 'node:assert/strict';
import './fixtures/physics-reference.js';
const { RopeSimulation } = globalThis;
let passed = 0;
function check(name, run) { run(); passed++; console.log(`ok ${passed} - ${name}`); }

function simulateAtHz(hz, seconds = 4) {
  const rope = new RopeSimulation({ length: 180 });
  rope.beginDrag(0, 204); rope.moveDrag(92, 170); rope.endDrag();
  const frames = Math.round(hz * seconds);
  for (let i = 0; i < frames; i++) rope.stepFrame(1 / hz);
  return rope;
}

check('fixed-step Verlet simulation keeps the anchor pinned', () => {
  const rope = simulateAtHz(60);
  assert.equal(rope.points[0].x, 0);
  assert.equal(rope.points[0].y, 0);
});

check('constraint solver keeps maximum segment stretch bounded after settling', () => {
  for (const hz of [30, 60, 144]) {
    const rope = simulateAtHz(hz, 8);
    assert.ok(rope.maxStretch() < 1.2, `${hz} Hz stretch=${rope.maxStretch()}`);
  }
});

check('fixed timestep produces comparable endpoint position across display rates', () => {
  const endpoints = [30, 60, 144].map((hz) => simulateAtHz(hz).endpoint);
  const spreadX = Math.max(...endpoints.map((p) => p.x)) - Math.min(...endpoints.map((p) => p.x));
  const spreadY = Math.max(...endpoints.map((p) => p.y)) - Math.min(...endpoints.map((p) => p.y));
  assert.ok(spreadX < 5, `x spread ${spreadX}`);
  assert.ok(spreadY < 5, `y spread ${spreadY}`);
});

check('pointer capture drag moves the endpoint and remains finite', () => {
  const rope = new RopeSimulation({ length: 180 });
  assert.equal(rope.beginDrag(0, 204), true);
  rope.moveDrag(54, 150);
  rope.stepFrame(1 / 60);
  assert.ok(Number.isFinite(rope.endpoint.x) && Number.isFinite(rope.endpoint.y));
  assert.ok(rope.endpoint.x > 20);
});

check('drag outside the charm does not capture it', () => {
  const rope = new RopeSimulation({ length: 180 });
  assert.equal(rope.beginDrag(300, 300), false);
  assert.equal(rope.drag, null);
});
console.log(`# ${passed} physics checks passed`);
