"use strict";
const test=[];for(let i=-2;i<=2;i++)for(let j=-2;j<=2;j++)for(let k=-2;k<=2;k++){
  const a=[i,j,k];const first=a.find(u=>u!==0);
  if(first>0&&a.some(u=>Math.abs(u)===1))test.push(a);
}
if(test.length!==49)throw Error("wrong primitive half-cube");
if(885>=9*128)throw Error("inverse bound");
if(189*106*100>=50*333*121)throw Error("basis bound");
console.log({primitiveDirections:test.length,inverseNormTimesRadiusSq:"885/128"});
