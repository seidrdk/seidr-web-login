import {
  redirectIfLoggedIn,
  signInWithPassword,
} from "./auth.js";

const page = document.body.dataset.page;

async function initLogin() {
  await redirectIfLoggedIn();

  const form = document.getElementById("login-form");
  const emailInput = document.getElementById("email");
  const passwordInput = document.getElementById("password");
  const message = document.getElementById("login-message");

  form.addEventListener("submit", async (event) => {
    event.preventDefault();

    message.textContent = "Signing in...";

    const email = emailInput.value.trim();
    const password = passwordInput.value;
    const { data, error } = await signInWithPassword(email, password);

    if (error) {
      message.textContent = error.message;
      return;
    }

    if (data.session) {
      window.location.href = "/app";
    }
  });
}

if (page === "login") {
  initLogin();
}
