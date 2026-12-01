if (window.supabase) {
  window.socializerSupabase = window.supabase.createClient(
    "https://froknkjpnbqdsnilhfge.supabase.co",
    "sb_publishable_NtXKT2fehx5nbJPLloKTNA_ZbC0Igfn",
  );
} else {
  console.error("Supabase JS nie zostało załadowane. Aplikacja użyje danych lokalnych.");
}
