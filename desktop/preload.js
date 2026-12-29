'use strict';
const { contextBridge, ipcRenderer } = require('electron'), q = () => ipcRenderer.sendSync('get');
contextBridge.exposeInMainWorld('DESKTOP', { started: q().started, get: k => q()[k], set: (k, v) => ipcRenderer.send('set', k, v) });
