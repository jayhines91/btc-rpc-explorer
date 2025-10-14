"use strict";

const btc = require("./coins/btc.js");
const verium = require("./coins/verium.js");

module.exports = {
	"BTC": btc,
	"VRM": verium,

	"coins":["BTC", "VRM"]
};