const { test, after } = require("node:test");
const assert = require("node:assert");
const server = require("../src/server");

const listening = new Promise((resolve) => server.listen(0, resolve));
after(() => server.close());

test("GET /health répond ok", async () => {
  await listening;
  const res = await fetch(`http://127.0.0.1:${server.address().port}/health`);
  assert.strictEqual(res.status, 200);
  assert.deepStrictEqual(await res.json(), { status: "ok" });
});

test("GET / renvoie le message", async () => {
  await listening;
  const res = await fetch(`http://127.0.0.1:${server.address().port}/`);
  assert.strictEqual((await res.json()).message, "Hello Docker");
});
