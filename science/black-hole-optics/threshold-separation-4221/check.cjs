'use strict';
const A=x=>{if(!x)throw Error('guard')};let pairs=0,matched=0;
for(let b=1;b<=12;b++)for(let B=1;B<=12;B++)for(let y=-12;y<=12;y++)for(let Y=-12;Y<=12;Y++){
 if(!y||!Y)continue;
 if(b*y*y===B*Y*Y&&b*y===B*Y){A(b===B&&y===Y);matched++}
 pairs++;
}
let tangents=0;
for(let B=1;B<=12;B++)for(let y=-12;y<=12;y++)for(let b=-6;b<=6;b++)for(let d=-6;d<=6;d++){
 if(!y||!(b||d))continue;
 A(b*y*y-2*B*y*d!==0||2*b*y-2*B*d!==0);
 tangents++;
}
console.log({pairs,matched,tangents});
