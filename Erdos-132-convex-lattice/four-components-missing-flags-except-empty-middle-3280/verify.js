"use strict";
const P=[2,1,1],G=[1,0,1],S=[[2,2,1],[2,2,1],[1,1,0]];
let fills=0,end=0,middle=0;
for(let x=0;x<=2;x++)for(let y=0;y<=2;y++)for(let z=0;z<=2;z++)for(let w=0;w<=2;w++){
 const a=[x,y,z,w],j=x+y+z+w;
 if(P[x]+G[y]+G[z]+P[w]+S[x][y]+S[y][z]+S[z][w]>12-j)throw Error("base");
 fills++;
 for(let b=0;b<=4;b++)for(let gamma=1;gamma<=2;gamma++){
  if(2*gamma>b||b-gamma>2||j<3+b)continue; // real insertion requires at least one pin
  for(let g=0;g<4;g++)if(a[g]===0){
   if(gamma!==1||(b!==2&&b!==3)||(j!==5&&j!==6)||a.some((v,h)=>h!==g&&v===0))throw Error("empty roster");
   if((g===0||g===3))end++;else middle++;
  }
 }
}
if(fills!==81||end!==10||middle!==10)throw Error("totals");
console.log("fill-vectors",fills,"end-empty profiles",end,"middle-empty profiles",middle);
