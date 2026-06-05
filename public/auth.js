import { supabase } from "./supabaseClient.js";

export async function getSession() {
  const { data, error } = await supabase.auth.getSession();

  if (error) {
    console.error("Session error:", error);
    return null;
  }

  return data.session;
}

export async function redirectIfLoggedIn() {
  const session = await getSession();

  if (session) {
    window.location.href = "/app";
  }
}

export async function signInWithPassword(email, password) {
  return await supabase.auth.signInWithPassword({
    email,
    password,
  });
}

export async function signOut() {
  await supabase.auth.signOut();
  window.location.href = "/login";
}
