// Member Template — confirmation emails (Google Apps Script + Gmail, free)
// Deploy: Web app, Execute as Me, Access: Anyone. Paste URL into index.html CONFIG.

var HOST_EMAIL = "jobbiecsp@gmail.com"; // <-- change per project
var SITE_NAME = "Wisdomization™ 智汇轩"; // <-- change per project

function doPost(e) {
  var d = JSON.parse(e.postData.contents || "{}");
  var name = d.name || "", email = d.email || "";
  // Applicant confirmation
  if (email) MailApp.sendEmail(email,
    SITE_NAME + " — Registration received 登記已收到",
    "Hello " + name + ",\n\nThank you for joining " + SITE_NAME + ".\n" +
    "Your registration is received and waiting for host approval. We will email you when approved.\n\n" +
    "多謝你加入。登記已收到，等待審批，批核後會電郵通知你。\n\nJust Jobie · Learn. Evolve. Together.");
  // Host notification
  MailApp.sendEmail(HOST_EMAIL,
    SITE_NAME + " — New member pending approval: " + name,
    "New applicant\nName: " + name + "\nEmail: " + email +
    "\n\nApprove / remove: Supabase → Table Editor → profiles → status = approved / removed");
  return ContentService.createTextOutput(JSON.stringify({ok:true}))
    .setMimeType(ContentService.MimeType.JSON);
}
