/* Rank48 O28: integer feedback token replay. */
const T=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4],[8,16,4]];
function rows(n,r,i=0){if(!r)return [[]];const z=[];for(let j=i;j<T.length;j++)if(T[j][0]<=r&&T[j][1]<=n)for(const t of rows(n-T[j][1],r-T[j][0],j))z.push([j,...t]);return z;}
for(const [n,r,b,want] of [[26,5,3,[[0,0,0,1],[0,0,0,2],[0,0,3]]],[22,8,4,[[0,7],[3,5]]],[17,6,3,[]],[18,6,3,[[0,5]]]]){
 const bad=rows(n,r).filter(t=>t.reduce((a,i)=>a+T[i][2],0)>b);
 if(JSON.stringify(bad)!==JSON.stringify(want))throw Error(JSON.stringify({n,r,b,bad}));
 console.log(JSON.stringify({n,r,b,bad:bad.map(t=>t.map(i=>T[i]))}));
}
