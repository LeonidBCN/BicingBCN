const express = require("express");
const config = require("./config/config");
const routes = require("./routes/routes");
const { notFound } = require("./middlewares/error.middleware");
const api = express();
api.use(express.json());

api.use("/bicing", routes);
api.use(notFound);

api.listen(config.port, () => {
  console.log("===========================================");
  console.log(`Servidor corriendo en puerto ${config.port}`);
  console.log(`URL: http://localhost:${config.port}`);
  console.log("===========================================");
});
