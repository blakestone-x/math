const text=console.log;
// Exact finite checker: run Node or embed function body, output 29 masks,22916 triples,0 failures
console.log((function(){

const pairs=[[0,0],[0,1],[0,2],[1,1],[1,2],[2,2]],states=[[-1,-1],...pairs];
function has(mask,a,b){let i=states.findIndex(([x,y])=>x===Math.min(a,b)&&y===Math.max(a,b));return !!(mask&(1<<i))}
function can(mask,p,q){if(p!==q&&(mask&1))return true;for(let i=1;i<7;i++)if(mask&(1<<i)){let [a,b]=states[i];if((a!==p&&b!==q)||(a!==q&&b!==p))return true}return false}
function Ptest(mask){for(let p=0;p<3;p++)for(let q=0;q<3;q++)for(let w=0;w<3;w++){if(!can(mask,p,w)||!can(mask,q,w))continue;if(w!==p&&w!==q&&(mask&1))continue;let ok=false;for(let l=0;l<3;l++)for(let k=0;k<3;k++)if(l!==p&&l!==q&&k!==w&&has(mask,l,k))ok=true;if(!ok)return false;}return true}
function exchange(mask){let z=!!(mask&1),lin=new Set(),distinct=false;for(let i=1;i<7;i++)if(mask&(1<<i)){let [a,b]=states[i];lin.add(a);lin.add(b);if(a!==b)distinct=true}if(distinct&&!z)return false;if(z&&lin.size<2)return false;if(z&&!distinct)return false;return true}
function compatible(mask,m2){if((mask&1)&&(m2&1))return true;for(let i=1;i<7;i++)if(mask&(1<<i)){let [a,b]=states[i];for(let j=1;j<7;j++)if(m2&(1<<j)){let [u,v]=states[j];if((a!==u&&b!==v)||(a!==v&&b!==u))return true}}return false}
function patOK(x,y,b,P,Q){if((x&1)&&(y&1)&&P!==Q&&!(b&1))return true;// incoherent global Z output possible only if B lacks Z
for(let a=0;a<3;a++)for(let c=0;c<3;c++)for(let d=0;d<3;d++){
 if(!has(x,a,d)||!has(y,c,d))continue;
 if(!((a!==P&&c!==P&&d!==Q)||(a!==Q&&c!==Q&&d!==P)))continue;
 let good=false;for(let j=1;j<7;j++)if(b&(1<<j)){let [u,v]=states[j];if((u!==a&&u!==c&&v!==d)||(v!==a&&v!==c&&u!==d))good=true}
 if(!good)return true;
}return false}
function show(m){return states.filter((_,i)=>m&(1<<i))}
let masks=[];for(let m=1;m<128;m++)if(Ptest(m)&&exchange(m))masks.push(m)
let fails=[],configs=0;for(let b of masks)for(let x of masks)for(let y of masks){
 if(!compatible(b,x)||!compatible(b,y))continue;configs++;let fail=true;for(let [p,q]of pairs)if(can(x,p,q)&&can(y,p,q)&&!patOK(x,y,b,p,q)){fail=false;break}
 if(fail)fails.push([b,x,y])
}
return {num:masks.length,configs,fails:fails.length}

})());
