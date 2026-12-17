const http = require("node:http");

const PORT = process.env.PORT || 3000;
const APP_ENV = process.env.APP_ENV || "dev";

const server = http.createServer((req, res) => {
  res.writeHead(200, { "Content-Type": "application/json" });
  if (req.url === "/health") {
    return res.end(JSON.stringify({ status: "ok" }));
  }
  res.end(JSON.stringify({ message: "Hello Docker", env: APP_ENV }));
});

if (require.main === module) {
  server.listen(PORT, () => console.log(`[${APP_ENV}] écoute sur le port ${PORT}`));
}

module.exports = server;
