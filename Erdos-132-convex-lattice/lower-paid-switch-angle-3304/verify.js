"use strict";
function verify(){
 const ck=(q,s)=>{if(!q)throw Error(s);};
 ck(51*400<9*2296,"sin c <3/20");
 ck(391*6400>6241*400,"cos c >79/80");
 ck((6*79*40)-(3*7*80)>3*7*80*10,"cos(l+c)>3/4 by product bound");
 // 79*16/(80*15) - 7*51/(18*625) > 80/79.
 ck((79*16*18*625-7*51*80*15)*79 >80*80*15*18*625,"angle margin");
 const D=[[2],[2,3],[3,4],[4,5],[5]], end=[],left=[25,26];
 for(const n of left)for(let a=0;a<5;a++)for(let b=a+1;b<5;b++)for(let mask=0;mask<4;mask++){
  const paid=(mask&1)+((mask>>1)&1), separate=b-a>1;
  const losses=new Set(D[a].concat(D[b])).size-(separate?Number(a>0&&a<4&&!!(mask&1))+Number(b>0&&b<4&&!!(mask&2)):0);
  if(n-30+paid+losses>0)end.push([n,a,b,paid,losses].join(" "));
 }
 const rows=end.join("\n");
 ck(rows==="26 1 2 2 3\n26 2 3 2 3","only adjacent directly paid switch cases");
 return "Strict angle bounds and residual switch positions checked.\nn switch1 switch2 direct interior\n"+rows+"\n";
}
if(typeof console!=="undefined")console.log(verify().trimEnd());
