// Data-only extraction from previously recovered scripts. Does not run the game.
const fs = require('fs');
const path = require('path');
const {parseFile} = require('./gd-literals.cjs');
const root = path.resolve(__dirname, '..');
const output = path.join(root, 'outputs');
if (!/^E:\\codex\\/i.test(fs.realpathSync(output))) throw Error('Output outside task storage root');
const files = Object.fromEntries(['defs', 'kit_data', 'skill_data'].map(id => {
  const file = path.join(output, 'recovered', 'core', id + '.gd');
  const parsed = parseFile(file);
  if (parsed.errors.length) throw Error(JSON.stringify(parsed.errors));
  return [id, parsed];
}));
const lang = JSON.parse(fs.readFileSync(path.join(root, 'work/extracted/lang/zh-CN.json'), 'utf8')).src;
const k = files.kit_data.constants;
const balance = files.defs.constants.BALANCE;
const names = {knight:'骑士', ranger:'游侠', mage:'法师', assassin:'刺客', monk:'武僧', elementalist:'元素使'};
function evidence(file, data) {
  return {source:'recovered/core/' + file + '.gd', line:files[file].positions.get(data), data};
}
const classes = Object.entries(names).map(([id, name]) => ({
  id, name, guard_bp:balance.guard[id], guard_end_bp:balance.guard_end[id],
  damage_pct:balance.cdmg[id], damage_end_pct:balance.cdmg_end[id],
  extra_dodge_bp:balance.dodge[id], big_enemy_damage_bp:balance.boss[id],
  kit:evidence('kit_data', k.CLASS_KIT[id]),
  ascendancies:k.CLASS_ASC[id]
}));
const ascendancies = Object.entries(k.ASCENDANCIES).map(([id, data]) => ({
  id, name:lang[data.name] || data.name, cls:data.cls, source:evidence('kit_data', data),
  cornerstone:{name:lang[k.TALENTS[data.nodes[0]].name] || k.TALENTS[data.nodes[0]].name,
    ...evidence('kit_data', k.TALENTS[data.nodes[0]])}
}));
function select(file, group, ids) {
  return Object.fromEntries(ids.map(id => [id,evidence(file, files[file].constants[group][id])]));
}
const data = {
  version:'Dungekon Online Playtest 0.53.142', date:'2026-12-10',
  scope:'Static recovered client implementation; no game or server execution',
  pck_sha256:'5a6928abe18fa4a66ca18baa17b6b4baea3eb8b352b8c04a8b1b22194c2cfaf1',
  classes, ascendancies,
  buffs:select('kit_data','BUFFS',['resolve','combo','att_fire','att_cold','att_storm','att_venom','prismatic','warcry','veil','tempo','bedrock']),
  statuses:select('kit_data','STATUS',['mark','tremor','vulnerable','burn','chill','static','poison']),
  reactions:evidence('kit_data', k.REACTIONS),
  skills:select('skill_data','SKILLS',['k_split','r_quick','r_dead','a_fang','a_evis','a_rupture','mk_fist','mk_shatter','mk_golem','el_spark','el_ring','el_shift']),
  units:{basis_points_per_percent:100, rule_icd_to_ms_divisor:10, scalar_one:10000, hit_pm_one:1000},
  coverage:{classes:classes.length, ascendancy_cornerstones:ascendancies.length}
};
if (classes.length !== 6 || ascendancies.length !== 18) throw Error('Unexpected coverage');
fs.writeFileSync(path.join(output, '职业被动证据.json'), JSON.stringify(data, null, 2) + '\n');
JSON.parse(fs.readFileSync(path.join(output, '职业被动证据.json'), 'utf8'));
const report = fs.readFileSync(path.join(output, '职业被动机制.md'), 'utf8');
const references = report.split('](./').slice(1).map(s => s.split(')')[0]);
for (const ref of references) {
  const [relative, anchor] = ref.split('#L');
  const target = path.resolve(output, relative);
  if (!fs.existsSync(target)) throw Error('Missing report reference: ' + ref);
  if (anchor && Number(anchor) > fs.readFileSync(target, 'utf8').split('\n').length) throw Error('Source line outside file: ' + ref);
}
if (report.includes(String.fromCharCode(0xfffd))) throw Error('Report contains replacement characters');
const validation = {date:'2026-12-10', mode:'data-only extraction and artifact verification',
  gameExecuted:false, classes:classes.length, cornerstonePassives:ascendancies.length,
  reportBytes:Buffer.byteLength(report), referencesChecked:references.length,
  parseErrors:0, missingReferences:0, generatedTestCaches:0};
fs.writeFileSync(path.join(output,'职业被动校验.json'),JSON.stringify(validation,null,2)+'\n');
console.log(JSON.stringify(validation));
