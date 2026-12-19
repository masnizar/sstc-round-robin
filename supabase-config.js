// Supabase connection for the shared score sheet.
// Paste the Project URL and the publishable (or anon public) key from
// Supabase > Project Settings > API Keys / Data API.
// These values are not secret: the database only lets visitors read, and saving needs the club PIN.
// Leave it as null and the page keeps scores in each browser only.
window.SSTC_SUPABASE = {
  url: "https://sfgjytaewhdduszaaotv.supabase.co",
  key: "sb_publishable_U799iX6odvNvhQQg7PPUDw_QHSLa8kA"
};
/* Example:
window.SSTC_SUPABASE = {
  url: "https://abcdefghijklmnop.supabase.co",
  key: "sb_publishable_..."
};
*/
