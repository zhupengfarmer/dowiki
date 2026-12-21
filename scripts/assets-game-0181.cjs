'use strict';

const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');
const root = require('./env.cjs').setup();
const sharp = require('sharp');

const assetsDir = path.join(root, 'outputs/攻略站/assets');
const logDir = path.join(root, 'work/logs/game-update-current');
const index = JSON.parse(fs.readFileSync(path.join(root, 'outputs/pck-index.json'), 'utf8'));
const entries = new Map(index.entries.map(e => [e.path, e]));
const hash = (data, algorithm = 'sha256') => crypto.createHash(algorithm).update(data).digest('hex');

function verifyDestination(directory) {
  fs.mkdirSync(directory, { recursive: true });
  const resolved = fs.realpathSync.native(directory).replace(/\\/g, '/');
  if (!/^E:\/codex(?:\/|$)/i.test(resolved)) throw Error(`Destination outside E:/codex: ${resolved}`);
}

function encodedImage(container, label) {
  if (container.toString('ascii', 0, 4) !== 'GST2') throw Error(`${label}: unsupported texture container`);
  const png = Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]);
  const candidates = [
    { offset: container.indexOf('RIFF'), format: 'webp' },
    { offset: container.indexOf(png), format: 'png' }
  ].filter(x => x.offset >= 0).sort((a, b) => a.offset - b.offset);
  if (!candidates.length) throw Error(`${label}: no embedded WEBP or PNG`);
  const { offset, format } = candidates[0];
  let end;
  if (format === 'webp') {
    if (offset + 12 > container.length || container.toString('ascii', offset + 8, offset + 12) !== 'WEBP') {
      throw Error(`${label}: invalid RIFF WEBP header`);
    }
    end = offset + 8 + container.readUInt32LE(offset + 4);
    if (end > container.length || end < offset + 20) throw Error(`${label}: RIFF length outside container`);
    let at = offset + 12;
    while (at < end) {
      if (at + 8 > end) throw Error(`${label}: truncated WEBP chunk`);
      const size = container.readUInt32LE(at + 4);
      at += 8 + size + (size & 1);
      if (at > end) throw Error(`${label}: WEBP chunk outside RIFF`);
    }
    if (at !== end) throw Error(`${label}: incorrect WEBP boundary`);
  } else {
    let at = offset + png.length;
    let first = true;
    while (true) {
      if (at + 12 > container.length) throw Error(`${label}: truncated PNG chunk`);
      const size = container.readUInt32BE(at);
      const type = container.toString('ascii', at + 4, at + 8);
      if (first && (type !== 'IHDR' || size !== 13)) throw Error(`${label}: invalid PNG IHDR`);
      first = false;
      at += 12 + size;
      if (at > container.length) throw Error(`${label}: PNG chunk outside container`);
      if (type === 'IEND') {
        if (size !== 0) throw Error(`${label}: invalid PNG IEND`);
        end = at;
        break;
      }
    }
  }
  return { data: container.subarray(offset, end), format, offset, length: end - offset };
}

// Art.actor_db maps bosses/ss_* to the corresponding chars/* animation.
// Art.frames interprets idle as [count, frameWidth, frameHeight, fps, loop].
function actorFrames(actor) {
  const current = path.join(root, 'work/reproduction/game-update-current/game/anim_db.gd');
  const source = fs.existsSync(current) ? current : path.join(root, 'outputs/recovered/game/anim_db.gd');
  const text = fs.readFileSync(source, 'utf8');
  const start = text.indexOf(`"chars/${actor}": {`);
  if (start < 0) throw Error(`Missing animation metadata: ${actor}`);
  const stop = text.indexOf('\n\t}', start);
  if (stop < 0) throw Error(`Unterminated animation metadata: ${actor}`);
  const match = text.slice(start, stop).match(/"idle"\s*:\s*\[\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)/);
  if (!match) throw Error(`Missing idle metadata: ${actor}`);
  return { count: Number(match[1]), width: Number(match[2]), height: Number(match[3]), source: path.relative(root, source).replace(/\\/g, '/') };
}

function visibleBounds(data, width, height, left = 0, top = 0, frameWidth = width, frameHeight = height) {
  let x0 = frameWidth, y0 = frameHeight, x1 = -1, y1 = -1;
  for (let y = 0; y < frameHeight; y++) {
    for (let x = 0; x < frameWidth; x++) {
      if (data[((top + y) * width + left + x) * 4 + 3] === 0) continue;
      x0 = Math.min(x0, x); y0 = Math.min(y0, y);
      x1 = Math.max(x1, x); y1 = Math.max(y1, y);
    }
  }
  return x1 < 0 ? null : { left: left + x0, top: top + y0, width: x1 - x0 + 1, height: y1 - y0 + 1 };
}

async function main() {
  verifyDestination(assetsDir);
  verifyDestination(logDir);
  const fd = fs.openSync(index.input, 'r');
  const packSize = fs.fstatSync(fd).size;
  function readEntry(name) {
    const e = entries.get(name);
    if (!e) throw Error(`Package entry missing: ${name}`);
    if (e.flags !== 0) throw Error(`Only unencrypted entries are supported: ${name}`);
    if (!Number.isSafeInteger(e.offset) || !Number.isSafeInteger(e.size) || e.offset < 0 || e.size <= 0 || e.offset > packSize - e.size) {
      throw Error(`Package entry outside file: ${name}`);
    }
    if (e.size > 64 * 1024 * 1024) throw Error(`Unexpectedly large selected entry: ${name}`);
    const data = Buffer.alloc(e.size);
    if (fs.readSync(fd, data, 0, data.length, e.offset) !== data.length) throw Error(`Short package read: ${name}`);
    if (e.md5 && hash(data, 'md5') !== e.md5) throw Error(`Package index checksum mismatch: ${name}`);
    return data;
  }
  const slots = ['helm', 'shoulders', 'chest', 'gloves', 'belt', 'pants', 'boots', 'necklace', 'ring', 'weapon'];
  const icons = ['minion/ult_thunderhound', 'ui/mat_uber_key', 'ui/pouch_uber_key', 'ui/pouch_urp_any', ...slots.map(s => `ui/pouch_urp_${s}`)];
  const requests = [
    ...icons.map(key => ({ key, candidates: [`assets/hd/icons/${key}.png.import`, `assets/icons/${key}.png.import`] })),
    ...['knight', 'mage', 'assassin'].map(actor => ({
      key: `bosses/ss_${actor}/idle`, actor,
      candidates: [`assets/bosses/ss_${actor}/hd/idle.png.import`, `assets/bosses/ss_${actor}/idle.png.import`]
    }))
  ];
  const files = [];
  try {
    for (const request of requests) {
      const sourceImport = request.candidates.find(p => entries.has(p));
      if (!sourceImport) throw Error(`No image import found for ${request.key}`);
      const remap = readEntry(sourceImport).toString('utf8');
      const match = remap.match(/^path="res:\/\/(\.godot\/imported\/[^"\r\n]+\.ctex)"/m);
      if (!match) throw Error(`No texture path in ${sourceImport}`);
      const texture = match[1];
      const embedded = encodedImage(readEntry(texture), texture);
      // Decode all original pixels, rather than trusting metadata or a header alone.
      const decoded = await sharp(embedded.data, { failOn: 'warning', limitInputPixels: 100000000 }).ensureAlpha().raw().toBuffer({ resolveWithObject: true });
      const { width, height, channels } = decoded.info;
      if (channels !== 4) throw Error(`Expected RGBA decode for ${request.key}`);
      let output = sharp(decoded.data, { raw: { width, height, channels } });
      let crop = null, frame = null;
      if (request.actor) {
        const metadata = actorFrames(request.actor);
        const scale = width / (metadata.count * metadata.width);
        if (!Number.isInteger(scale) || scale < 1 || height !== metadata.height * scale) {
          throw Error(`Sprite dimensions disagree with animation metadata: ${request.key} ${width}x${height}`);
        }
        const frameWidth = metadata.width * scale, frameHeight = metadata.height * scale;
        for (let i = 0; i < metadata.count; i++) {
          crop = visibleBounds(decoded.data, width, height, i * frameWidth, 0, frameWidth, frameHeight);
          if (crop) { frame = { index: i, width: frameWidth, height: frameHeight, metadata }; break; }
        }
        if (!crop) throw Error(`No visible frame in ${request.key}`);
        const side = Math.max(crop.width, crop.height) + 16;
        const spareX = side - crop.width, spareY = side - crop.height;
        output = output.extract(crop).extend({
          left: Math.floor(spareX / 2), right: Math.ceil(spareX / 2),
          top: Math.floor(spareY / 2), bottom: Math.ceil(spareY / 2),
          background: { r: 0, g: 0, b: 0, alpha: 0 }
        });
      } else if (!visibleBounds(decoded.data, width, height)) {
        throw Error(`Empty icon: ${request.key}`);
      }
      const file = `assets/update-0181-${request.key.replace(/\//g, '-')}.png`;
      const destination = path.join(assetsDir, path.basename(file));
      const png = await output.png().toBuffer();
      const check = await sharp(png).ensureAlpha().raw().toBuffer({ resolveWithObject: true });
      if (!visibleBounds(check.data, check.info.width, check.info.height)) throw Error(`Empty generated image: ${file}`);
      if (request.actor && check.info.width !== check.info.height) throw Error(`Boss image is not square: ${file}`);
      fs.writeFileSync(destination, png);
      files.push({ key: request.key, file, source: `res://${sourceImport.replace(/\.import$/, '')}`, sourceImport, texture,
        embedded: { format: embedded.format, offset: embedded.offset, length: embedded.length },
        original: { width, height }, frame, crop,
        width: check.info.width, height: check.info.height, bytes: png.length, sha256: hash(png) });
    }
  } finally {
    fs.closeSync(fd);
  }
  const result = { pck: index.input, packageSha256: index.sha256, count: files.length,
    assets: Object.fromEntries(files.map(x => [x.key, x.file])), files };
  fs.writeFileSync(path.join(logDir, 'new-assets.json'), `${JSON.stringify(result, null, 2)}\n`);
  console.log(JSON.stringify({ count: files.length, bytes: files.reduce((n, x) => n + x.bytes, 0), manifest: 'work/logs/game-update-current/new-assets.json' }));
}

if (require.main === module) main().catch(error => { console.error(error); process.exitCode = 1; });
module.exports = { encodedImage, actorFrames, visibleBounds };
