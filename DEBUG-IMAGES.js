// 🔍 DEBUGGING SCRIPT - Jalankan di Console Browser Admin Panel
// Buka: diary-admin.html → F12 (DevTools) → Console → Paste script ini

// Check 1: Current Image Data
console.log('=== DEBUG: currentImageData ===');
console.log('currentImageData:', currentImageData);
console.log('Tipe:', typeof currentImageData);
console.log('Is Array:', Array.isArray(currentImageData));

// Check 2: localStorage
console.log('\n=== DEBUG: localStorage ===');
const entries = JSON.parse(localStorage.getItem('diaryEntries_v1')) || [];
console.log('Total entries:', entries.length);
entries.forEach((entry, idx) => {
  console.log(`Entry ${idx + 1}: "${entry.title}"`);
  console.log('  - imageData:', entry.imageData);
  console.log('  - imageData type:', Array.isArray(entry.imageData) ? 'Array' : typeof entry.imageData);
  if (Array.isArray(entry.imageData)) {
    console.log('  - img count:', entry.imageData.length);
    entry.imageData.forEach((img, i) => {
      console.log(`    - img[${i}]: ${img ? 'EXISTS (' + (img.length / 1024).toFixed(2) + 'KB)' : 'EMPTY'}`);
    });
  }
});

// Check 3: Form elements
console.log('\n=== DEBUG: Form Elements ===');
console.log('imageFile1 value:', document.getElementById('imageFile1')?.value);
console.log('imageFile2 value:', document.getElementById('imageFile2')?.value);
const preview1 = document.getElementById('imagePreview1');
const preview2 = document.getElementById('imagePreview2');
console.log('Preview1 src length:', preview1?.src?.length || 0);
console.log('Preview2 src length:', preview2?.src?.length || 0);
console.log('Preview1 container visible:', document.getElementById('imagePreviewContainer1')?.classList.contains('show'));
console.log('Preview2 container visible:', document.getElementById('imagePreviewContainer2')?.classList.contains('show'));

// Check 4: Last entry
console.log('\n=== DEBUG: Last Entry ===');
if (entries.length > 0) {
  const latest = entries[entries.length - 1];
  console.log('Title:', latest.title);
  console.log('Date:', latest.date);
  console.log('Has imageData:', !!latest.imageData);
  console.log('ImageData value:', latest.imageData);
}

console.log('\n✅ Debug info logged above!')
