
// Background service worker for Tab Assassin
// Will add auto-close logic in Day 2

chrome.runtime.onInstalled.addListener(() => {
  console.log('Tab Assassin installed! ⚔️');
  
  // Set default settings
  chrome.storage.local.set({
    whitelistPinned: true,
    autoCloseHours: 24
  });
});
