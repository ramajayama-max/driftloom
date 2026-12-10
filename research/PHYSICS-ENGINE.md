# Physics engine

> Historical note: the JavaScript engine below belonged to the earlier desktop prototype. The shipped Omarchy panel now has a compact QML fixed-step Verlet simulation; see [current architecture](../docs/ARCHITECTURE.md).

## Implemented model

`apps/desktop/ui/physics.js` implements a 20-segment Verlet rope with a fixed `1/240 s` timestep. Per-frame elapsed time is clamped to 50 ms and simulation catch-up to twelve steps. Gravity is integrated into previous/current positions, then eight distance-constraint passes preserve the nominal segment length while pinning the top anchor. Damping differs between Standard/Elastic and Full/Reduced modes. The hot loop reuses fixed point objects and allocates no per-step arrays.

Pointer capture moves the last rope point and carries an impulse into the previous position, producing a fling. Pointer movement near a charm adds a small nudge. The rope frame callback stops scheduling after velocities fall below a threshold and wakes on resize/settings/input.

Stacked charms are drawn at the endpoint but share one simulated endpoint. Charm-to-charm collisions, individual weights, bead particles, ring-specific anchors, and double-pendulum objects are not implemented. Gravity, constraint and damping values are original provisional values; no upstream coefficients were recovered.

## Verification

Automated tests cover pinned anchor, segment stretch after settling at 30/60/144 Hz, frame-rate-comparable endpoint result, finite endpoint after drag, and rejecting a far-away pointer. All five pass with Node 26.14.0. These tests assess Driftloom only; they do not establish parity with Hangly.
