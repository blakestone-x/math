"use strict";
const fs=require("node:fs"), crypto=require("node:crypto"), vm=require("node:vm");
if(process.argv.length!==3) throw Error("usage: node verify.js path/to/immutable-3312-verify.js");
const source=fs.readFileSync(process.argv[2]);
const digest=crypto.createHash("sha256").update(source).digest("hex");
if(digest!=="1c31c7d4f99cc3f5e31f53b140abb8864af39da668cca905f53ce338cffd455d") throw Error("wrong predecessor bytes");
const run=vm.runInNewContext(source.toString("utf8")+"\nrun", {console:undefined});
const check=(x,m)=>{if(!x)throw Error(m);};
console.log("n R h b i q e old-positive old-max internal-saving new-max");
for(const [q,b,i,count] of [[0,2,1,52],[0,1,2,14],[1,2,1,24],[1,1,2,24]]){
 const a=run(26,9,5,b,i,0,q);
 const atMostPinToE=b===1?0:1, pinPairs=i*(i-1)/2;
 const saving=1+i-atMostPinToE-pinPairs;
 check(a.left===count&&a.max===1,"old residual changed");
 check(a.max-saving<=0,"positive residual");
 console.log([26,9,5,b,i,q,a.e,a.left,a.max,saving,a.max-saving].join(" "));
}
