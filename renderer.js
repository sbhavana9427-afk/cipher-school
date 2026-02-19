const webview = document.getElementById('webview');
const backBtn = document.getElementById('backBtn');
const forwardBtn = document.getElementById('forwardBtn');
const minimizeBtn = document.getElementById('minimizeBtn');
const maximizeBtn = document.getElementById('maximizeBtn');
const closeBtn = document.getElementById('closeBtn');

// Navigation buttons
backBtn.addEventListener('click', () => {
  if (webview.canGoBack()) {
    webview.goBack();
  }
});

forwardBtn.addEventListener('click', () => {
  if (webview.canGoForward()) {
    webview.goForward();
  }
});

// Window controls
minimizeBtn.addEventListener('click', () => {
  window.electronAPI.minimize();
});

maximizeBtn.addEventListener('click', () => {
  window.electronAPI.maximize();
});

closeBtn.addEventListener('click', () => {
  window.electronAPI.close();
});
