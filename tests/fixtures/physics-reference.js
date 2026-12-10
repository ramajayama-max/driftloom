class RopeSimulation {
  constructor({ segments = 20, length = 190, gravity = 1750, damping = 0.993, stiffness = 1, reduced = false } = {}) {
    this.count = Math.max(2, segments);
    this.length = length;
    this.gravity = gravity;
    this.damping = damping;
    this.stiffness = stiffness;
    this.reduced = reduced;
    this.fixedDt = 1 / 240;
    this.accumulator = 0;
    this.points = [];
    this.anchor = { x: 0, y: 0 };
    this.drag = null;
    this.reset(0, 0, length);
  }

  reset(x, y, length = this.length) {
    this.length = length;
    this.anchor.x = x;
    this.anchor.y = y;
    this.points.length = 0;
    for (let i = 0; i <= this.count; i++) {
      const py = y + (length * i) / this.count;
      this.points.push({ x, y: py, px: x, py });
    }
    this.accumulator = 0;
  }

  setLength(length) {
    const end = this.points[this.count];
    const x = this.anchor.x;
    const y = this.anchor.y;
    const angle = Math.atan2(end.y - y, end.x - x);
    this.reset(x, y, length);
    const target = this.points[this.count];
    const dx = Math.sin(angle) * Math.min(12, Math.abs(end.x - x) * 0.1);
    target.x += dx;
    target.px = target.x;
  }

  beginDrag(x, y) {
    const end = this.points[this.count];
    if (Math.hypot(end.x - x, end.y + 24 - y) > 72) return false;
    this.drag = { x, y, lastX: x, lastY: y };
    return true;
  }

  moveDrag(x, y) {
    if (!this.drag) return;
    this.drag.lastX = this.drag.x;
    this.drag.lastY = this.drag.y;
    this.drag.x = x;
    this.drag.y = y;
    const end = this.points[this.count];
    end.x = x;
    end.y = y - 24;
    end.px = x - (x - this.drag.lastX) * 0.58;
    end.py = y - 24 - (y - this.drag.lastY) * 0.58;
  }

  endDrag() { this.drag = null; }

  stepFrame(seconds) {
    const dt = Math.min(0.05, Math.max(0, seconds));
    this.accumulator = Math.min(this.accumulator + dt, this.fixedDt * 12);
    let steps = 0;
    while (this.accumulator >= this.fixedDt && steps < 12) {
      this.#step(this.fixedDt);
      this.accumulator -= this.fixedDt;
      steps++;
    }
  }

  #step(dt) {
    const { points, count } = this;
    const acceleration = this.gravity * dt * dt * (this.reduced ? 0.55 : 1);
    for (let i = 1; i <= count; i++) {
      const p = points[i];
      if (this.drag && i === count) continue;
      const vx = (p.x - p.px) * (this.reduced ? 0.955 : this.damping);
      const vy = (p.y - p.py) * (this.reduced ? 0.955 : this.damping);
      p.px = p.x;
      p.py = p.y;
      p.x += vx;
      p.y += vy + acceleration;
    }
    const rest = this.length / count;
    const iterations = this.reduced ? 5 : 8;
    for (let pass = 0; pass < iterations; pass++) {
      points[0].x = this.anchor.x;
      points[0].y = this.anchor.y;
      for (let i = 0; i < count; i++) {
        const a = points[i], b = points[i + 1];
        const dx = b.x - a.x, dy = b.y - a.y;
        const distance = Math.hypot(dx, dy) || 0.0001;
        const correction = ((distance - rest) / distance) * this.stiffness;
        if (i === 0) {
          b.x -= dx * correction;
          b.y -= dy * correction;
        } else if (this.drag && i + 1 === count) {
          a.x += dx * correction;
          a.y += dy * correction;
        } else {
          const half = correction * 0.5;
          a.x += dx * half; a.y += dy * half;
          b.x -= dx * half; b.y -= dy * half;
        }
      }
    }
    points[0].x = this.anchor.x;
    points[0].y = this.anchor.y;
  }

  get endpoint() { return this.points[this.count]; }

  maxStretch() {
    let maximum = 0;
    const rest = this.length / this.count;
    for (let i = 0; i < this.count; i++) {
      const a = this.points[i], b = this.points[i + 1];
      maximum = Math.max(maximum, Math.hypot(b.x - a.x, b.y - a.y) / rest);
    }
    return maximum;
  }
}

globalThis.RopeSimulation = RopeSimulation;
