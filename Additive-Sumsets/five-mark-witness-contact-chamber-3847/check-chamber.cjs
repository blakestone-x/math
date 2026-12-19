"use strict";
const assert=require("node:assert/strict");
const W0=[[2,3,2],[2,-2,-3],[1,2,-2]];
const A=[[-1,0,1],[1,1,0],[0,0,0]], B=[[3,-1,-4],[-2,0,0],[-1,1,0]], C=[[-2,0,4],[1,0,-1],[1,0,1]];
const det=([[a,b,c],[d,e,f],[g,h,i]])=>a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);
let identities=0, guards=0, alternateOnly=0;
for(let D=-12;D<=8;D++)for(let Q=-32;Q<=32;Q++)for(let T=-32;T<=32;T++) {
 const U=W0.map((r,i)=>r.map((x,j)=>16*x+(2*Q+2*T+4*D)*A[i][j]+(2*T+D)*B[i][j]+(2*T-D)*C[i][j]));
 const expected=8*((24+2*D)*Q*Q+(64+2*D)*T*T+D*D*(10-5*D));
 assert.equal(det(U)-35*16**3,expected);
 assert.equal(U[2][0],16-2*D);
 assert.equal(U[2][0]-U[2][1]+U[2][2],-48-4*D);
 const [x,y,z]=U.map(r=>r[1]+r[2]);
 assert.deepEqual([x,y,z],[80+2*Q-5*D,-80+2*Q+5*D,4*T]);
 identities++;
 if(Math.abs(z)+Math.max(Math.abs(x),Math.abs(y),Math.abs(x+y))<80)continue;
 guards++;
 if(D>0){
   assert(2*Math.abs(Q)+4*Math.abs(T)>=5*D);
   assert(4*expected>=15*D*D*16**3/64);
   if(Math.abs(z)+Math.max(Math.abs(x),Math.abs(y))<80)alternateOnly++;
 }
 assert(det(U)>=35*16**3);
 assert.equal(det(U)===35*16**3,D===0&&Q===0&&T===0);
}
console.log({identities,guards,alternateOnly});

