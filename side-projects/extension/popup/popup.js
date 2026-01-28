// Load and display stats when popup opens
document.addEventListener('DOMContentLoaded', async () => {
  await updateStats();
  
  // Load settings
  const settings = await chrome.storage.local.get(['whitelistPinned']);
  document.getElementById('whitelist-pinned').checked = settings.whitelistPinned !== false;
});

// Update tab statistics
async function updateStats() {
  const tabs = await chrome.tabs.query({});
  const tabCount = tabs.length;
  const estimatedRAM = Math.round(tabCount * 80); // Rough estimate: 80MB per tab
  
  document.getElementById('tab-count').textContent = tabCount;
  document.getElementById('ram-usage').textContent = `${estimatedRAM} MB`;
}

// Nuke all tabs (except pinned if setting enabled)
document.getElementById('nuke-btn').addEventListener('click', async () => {
  const whitelistPinned = document.getElementById('whitelist-pinned').checked;
  
  const allTabs = await chrome.tabs.query({});
  const currentTab = await chrome.tabs.query({ active: true, currentWindow: true });
  
  const tabsToClose = allTabs.filter(tab => {
    // Don't close current tab (this popup)
    if (tab.id === currentTab[0].id) return false;
    
    // Don't close pinned tabs if setting enabled
    if (whitelistPinned && tab.pinned) return false;
    
    return true;
  });
  
  // Close tabs
  const tabIds = tabsToClose.map(tab => tab.id);
  if (tabIds.length > 0) {
    await chrome.tabs.remove(tabIds);
    alert(`Closed ${tabIds.length} tabs! 🔥`);
    window.close();
  } else {
    alert('No tabs to close!');
  }
});

// Auto-close old tabs (placeholder for now)
document.getElementById('auto-close-btn').addEventListener('click', () => {
  alert('Auto-close feature coming in Day 2! ⏰');
});

// Save settings
document.getElementById('whitelist-pinned').addEventListener('change', async (e) => {
  await chrome.storage.local.set({ whitelistPinned: e.target.checked });
});
