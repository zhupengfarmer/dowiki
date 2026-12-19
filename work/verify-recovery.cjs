const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const root = path.resolve(__dirname, '..');
const index = JSON.parse(fs.readFileSync(path.join(root, 'outputs/pck-index.json'), 'utf8'));
const digest = (b, algorithm = 'sha256') => crypto.createHash(algorithm).update(b).digest('hex');
const scripts = index.entries.filter(e => e.path.endsWith('.gdc')).map(e => {
  const original = fs.readFileSync(path.join(root, 'outputs/recovered/.autoconverted', e.path));
  const recoveredPath = e.path.replace(/\.gdc$/, '.gd');
  const recovered = fs.readFileSync(path.join(root, 'outputs/recovered', recoveredPath));
  if (original.length !== e.size || digest(original, 'md5') !== e.md5) throw Error('Bytecode mismatch: ' + e.path);
  if (!/\b(class_name|extends|const|func)\b/.test(recovered.toString('utf8'))) throw Error('Missing GDScript body: ' + recoveredPath);
  return { original_path: e.path, original_bytes: original.length, original_sha256: digest(original), pack_md5_verified: true, recovered_path: recoveredPath, recovered_bytes: recovered.length, recovered_sha256: digest(recovered), recovered_lines: recovered.toString('utf8').split(/\r?\n/).length };
});
const selected = index.entries.filter(e => fs.existsSync(path.join(root, 'work/extracted', e.path))).map(e => {
  const b = fs.readFileSync(path.join(root, 'work/extracted', e.path));
  if (b.length !== e.size || digest(b, 'md5') !== e.md5) throw Error('REA extraction mismatch: ' + e.path);
  return { path: e.path, sha256: digest(b), pack_md5_verified: true };
});
const result = { target: index.input, version: '0.53.142', pck_sha256: '5a6928abe18fa4a66ca18baa17b6b4baea3eb8b352b8c04a8b1b22194c2cfaf1', engine: index.engine, pck_entries: index.count, recovered_script_count: scripts.length, total_recovered_lines: scripts.reduce((n,s)=>n+s.recovered_lines,0), selected_rea_files_verified: selected.length, scripts, selected, limits: ['Static package and decompiler verification only.', 'Recovered source was not executed or compared against live server behavior.'] };
fs.writeFileSync(path.join(root, 'outputs/recovery-validation.json'), JSON.stringify(result, null, 2));
console.log(JSON.stringify({scripts:scripts.length, lines:result.total_recovered_lines, selected:selected.length, all_bytecode_md5_verified:true}));
