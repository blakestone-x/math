#!/usr/bin/env node
"use strict";
const assert = require("node:assert/strict");
const legacy = require("./mode0-positive.js");
const stable = require("./stable.js");

function check(mode, sign, sector) {
  const standalone = mode===0 && sign===1;
  assert(standalone ? sector===8 : sector>=0 && sector<=7);
  const x = (standalone?legacy:stable)(mode,sign,15,sector);
  console.log(JSON.stringify([mode,sign,sector,x.total,x.maxSeen,x.count]));
  assert.equal(x.stop,false);
  assert.equal(x.count[0],0,"open boxes remain");
}
const args=process.argv.slice(2).map(Number);
assert([0,2,3].includes(args.length));
if(args.length){assert([0,1].includes(args[0]));assert([-1,1].includes(args[1]));
  if(args.length===3)assert(args[0]===0&&args[1]===1?args[2]===8:Number.isInteger(args[2])&&args[2]>=0&&args[2]<=7);}
for (const [mode,sign] of [[0,1],[0,-1],[1,1],[1,-1]]) {
  if (args.length&&(mode!==args[0]||sign!==args[1])) continue;
  const sectors=mode===0&&sign===1?[8]:[0,1,2,3,4,5,6,7];
  for(const sector of sectors)if(args.length<3||args[2]===sector)check(mode,sign,sector);
}
