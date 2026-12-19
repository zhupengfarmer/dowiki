const fs=require('fs');
let s=fs.readFileSync('work/portal/migrate-0177.cjs','utf8');
s=s.replaceAll('baseline-0.53.176','baseline-0.53.177').replaceAll('game-update-20261215','game-update-20261215b').replaceAll('game-update-20261214b','game-update-20261215').replaceAll("gameVersion:'0.53.177'","gameVersion:'0.53.178'").replaceAll('27385341','27408329').replaceAll('ev_77d7ea401942199d2a683680482f415fa1b8511388efb2bfe5990dc409afadb6','ev_9211d0b7c30edc544795aad42cb944dcadb710720b72265070d739c0470b537c');
fs.writeFileSync('work/portal/migrate-0178.cjs',s);
