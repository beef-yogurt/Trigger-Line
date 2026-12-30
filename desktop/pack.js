'use strict';
/* Makes release/TriggerLine-Setup.exe. Works on Windows, Mac and Linux; needs NSIS (makensis) installed, nothing else.
   "node pack.js mac" makes the two Mac disk images (only on a Mac), "node pack.js linux" the Linux AppImage. */
const fs = require('fs'), path = require('path'), { execFileSync } = require('child_process'), here = (...p) => path.join(__dirname, ...p), v = require('./package.json').version, os = process.argv[2] || 'win';
fs.rmSync(here('game'), { recursive: true, force: true }); fs.cpSync(here('..', 'dist'), here('game'), { recursive: true });
/* a Mac sometimes keeps a disk image busy for a moment, which stops the whole build; that is worth another go */
try { for (let n = os === 'mac' ? 3 : 1; n--;) try { execFileSync(process.execPath, [here('node_modules', 'electron-builder', 'cli.js'), ...(os === 'win' ? ['--win', 'dir', '--x64'] : ['--' + os]), '--publish', 'never'], { cwd: __dirname, stdio: 'inherit' }); break; } catch (e) { if (!n) throw e; console.log('Trying the build once more.'); execFileSync('sleep', ['20']); } } finally { fs.rmSync(here('game'), { recursive: true, force: true }); }
if (os !== 'win') process.exit(0);
const app = here('..', 'release', 'win-unpacked'); for (const f of ['dxcompiler.dll', 'dxil.dll'] /* only for WebGPU, which the game doesn't use. The SwiftShader files stay: a PC without a working graphics driver needs them to start at all */) fs.rmSync(path.join(app, f), { force: true });
const ico = fs.readdirSync(here('..', 'release', '.icon-ico')).find(f => f.endsWith('.ico')); fs.copyFileSync(here('..', 'release', '.icon-ico', ico), here('..', 'release', 'icon.ico'));
const nsis = process.env.MAKENSIS || (process.platform === 'win32' && fs.existsSync('C:\\Program Files (x86)\\NSIS\\makensis.exe') ? 'C:\\Program Files (x86)\\NSIS\\makensis.exe' : 'makensis'); execFileSync(nsis, ['-V2', `-DVERSION=${v}`, here('setup.nsi')], { cwd: __dirname, stdio: 'inherit' }); console.log('release/TriggerLine-Setup.exe is ready.');
