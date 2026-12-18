const mats=[[[ -1,-1,-1],[1,1,1]],[[-1,0,-1],[0,1,1]],[[1,0,1],[-1,-1,0]],[[0,-1,-1,-1],[1,0,1,0]]];
function* perms(n,p=[],mask=0){if(p.length===n){yield p;return;}for(let j=1;j<=n;j++)if(!(mask>>(j-1)&1))yield*perms(n,[...p,j],mask|1<<(j-1));}
function legalSegment(p,y,M,j,l,r){
 const last=[null,null];
 for(let i=l;i<r;i++){const row=p[i]>y?0:1, s=M[row][j];if(!s||(last[row]!==null&&(p[i]-last[row])*s<0))return false;last[row]=p[i];}
 return true;
}
function brute(p,y,M,j=0,i=0){
 if(j===M[0].length)return i===p.length;
 for(let e=i;e<=p.length;e++){if(!legalSegment(p,y,M,j,i,e))break;if(brute(p,y,M,j+1,e))return true;}
 return false;
}
function greedy(p,y,M){let i=0;const cuts=[];for(let j=0;j<M[0].length;j++){const l=i;while(i<p.length&&legalSegment(p,y,M,j,l,i+1))i++;cuts.push(i);}
 return i===p.length?cuts:null;
}
for(const M of mats){
 const d=M.flat().filter(Boolean).length-1, out=[];
 for(let n=0;n<=6;n++){let distinct=0, predicted=0, maxDiam=0;
  for(const p of perms(n)){const Ys=[];for(let y=0;y<=n;y++){const g=greedy(p,y,M);if(!!g!==brute(p,y,M))throw Error("greedy mismatch "+p+" "+y);if(g)Ys.push(y);}
   if(!Ys.length)continue;distinct++;maxDiam=Math.max(maxDiam,Ys.at(-1)-Ys[0]);if(Ys.at(-1)-Ys[0]>d)throw Error("diameter "+p);
   for(const y of Ys){let cnt=0;for(let s=0;s<(1<<d);s++){let good=true,sign=1;for(let t=0;t<d;t++)if(s>>t&1){sign=-sign;if(!Ys.includes(y-t-1)){good=false;break;}}if(good)cnt+=sign;}predicted+=cnt;}
  }
  if(distinct!==predicted)throw Error("IE mismatch");out.push([n,distinct,maxDiam]);}
 console.log(JSON.stringify({M,d,out}));}
