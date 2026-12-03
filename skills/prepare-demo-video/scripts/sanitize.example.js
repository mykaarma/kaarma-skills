// Copy into the project as sanitize.js and fill in. Runs inside the page right before each screenshot.
// Goal: nothing real or off-message is ever captured: real staff/customer names, dealer names,
// phone numbers, emails, other partners/competitors, internal ids. Returns 'sanitized'.
(() => {
  const map = [
    // ["Real Name As Shown", "Dummy Name"],
    // ["Real Dealership Name", "Demo Motors of Springfield"],
  ];
  const w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  let n; while ((n = w.nextNode())) {
    let t = n.nodeValue;
    for (const [a, b] of map) if (t.includes(a)) t = t.split(a).join(b);
    t = t.replace(/\b[\w.+-]+@[\w-]+\.[\w.]+\b/g, 'jordan.lee@example.com')        // emails
         .replace(/\(?\b\d{3}\)?[ -.]?\d{3}[ -.]?\d{4}\b/g, '(555) 010-0199');       // US phone numbers
    if (t !== n.nodeValue) n.nodeValue = t;
  }
  document.querySelectorAll('input, textarea').forEach(i => { for (const [a, b] of map) if (i.value && i.value.includes(a)) i.value = i.value.split(a).join(b); });
  // Hide anything that names a product/partner that must not appear (rows, menu items, logos):
  const hidden = /\b(OtherPartnerA|OtherPartnerB)\b/;
  document.querySelectorAll('li, tr, mat-checkbox, .mat-mdc-list-item').forEach(el => { if (hidden.test(el.textContent)) el.style.display = 'none'; });
  document.querySelectorAll('img').forEach(i => { if (/otherpartnera|otherpartnerb/i.test(i.src)) i.style.visibility = 'hidden'; });
  return 'sanitized';
})()
