document.addEventListener("DOMContentLoaded", () => {
  if (window.lucide) window.lucide.createIcons();

  // Animate each section once; content stays visible if motion or APIs are unavailable.
  const motionPreference = window.matchMedia("(prefers-reduced-motion: reduce)");
  const entranceAnimations = new Set();
  if ("IntersectionObserver" in window && Element.prototype.animate) {
    const observer = new IntersectionObserver((entries) => {
      entries.forEach(({ target, isIntersecting }) => {
        if (!isIntersecting) return;
        observer.unobserve(target);
        if (motionPreference.matches || target.contains(document.activeElement)) return;
        const siblings = [...target.parentElement.children];
        const stagger = target.matches("article") ? Math.min(siblings.indexOf(target), 3) * 75 : 0;
        const animation = target.animate(
          [{ opacity: 0, translate: "0 20px" }, { opacity: 1, translate: "0 0" }],
          { duration: 600, delay: stagger, easing: "cubic-bezier(.2,.7,.2,1)", fill: "backwards" }
        );
        entranceAnimations.add(animation);
        animation.onfinish = animation.oncancel = () => entranceAnimations.delete(animation);
      });
    }, { threshold: 0.08 });
    document.querySelectorAll(".section-heading, .service-card, .detail-grid article, .process-grid article, .why-visual, .why-copy, .faq-layout, .journey-cta .container").forEach(element => observer.observe(element));
    motionPreference.addEventListener("change", () => {
      if (motionPreference.matches) entranceAnimations.forEach(animation => animation.cancel());
    });
    document.addEventListener("focusin", () => {
      entranceAnimations.forEach(animation => {
        if (animation.effect.target.contains(document.activeElement)) animation.cancel();
      });
    });
  }

  const toggle = document.querySelector(".menu-toggle");
  const menu = document.querySelector(".mobile-menu");
  const toggleMenu = (open) => {
    toggle.setAttribute("aria-expanded", String(open));
    toggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
    menu.hidden = !open;
    document.body.classList.toggle("menu-open", open);
    toggle.innerHTML = `<i data-lucide="${open ? "x" : "menu"}" aria-hidden="true"></i>`;
    if (window.lucide) window.lucide.createIcons();
  };

  toggle.addEventListener("click", () => toggleMenu(toggle.getAttribute("aria-expanded") !== "true"));
  menu.querySelectorAll("a").forEach((link) => link.addEventListener("click", () => toggleMenu(false)));
  document.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && !menu.hidden) { toggleMenu(false); toggle.focus(); }
  });
  window.addEventListener("resize", () => { if (window.innerWidth > 980) toggleMenu(false); });

  document.getElementById("year").textContent = new Date().getFullYear();
});

// document.addEventListener("DOMContentLoaded", () => {
//   if (window.lucide) window.lucide.createIcons();
//   const service = document.getElementById("service");
//   const requestedService = new URLSearchParams(window.location.search).get("service");
//   if (service && [...service.options].some(option => option.value === requestedService)) service.value = requestedService;

//   // Animate each section once; content stays visible if motion or APIs are unavailable.
//   const motionPreference = window.matchMedia("(prefers-reduced-motion: reduce)");
//   const entranceAnimations = new Set();
//   if ("IntersectionObserver" in window && Element.prototype.animate) {
//     const observer = new IntersectionObserver((entries) => {
//       entries.forEach(({ target, isIntersecting }) => {
//         if (!isIntersecting) return;
//         observer.unobserve(target);
//         if (motionPreference.matches || target.contains(document.activeElement)) return;
//         const siblings = [...target.parentElement.children];
//         const stagger = target.matches("article") ? Math.min(siblings.indexOf(target), 3) * 75 : 0;
//         const animation = target.animate(
//           [{ opacity: 0, translate: "0 20px" }, { opacity: 1, translate: "0 0" }],
//           { duration: 600, delay: stagger, easing: "cubic-bezier(.2,.7,.2,1)", fill: "backwards" }
//         );
//         entranceAnimations.add(animation);
//         animation.onfinish = animation.oncancel = () => entranceAnimations.delete(animation);
//       });
//     }, { threshold: 0.08 });
//     document.querySelectorAll(".section-heading, .service-card, .detail-grid article, .process-grid article, .why-visual, .why-copy, .planner-copy, .contact-layout, .faq-layout, .journey-cta .container").forEach(element => observer.observe(element));
//     motionPreference.addEventListener("change", () => {
//       if (motionPreference.matches) entranceAnimations.forEach(animation => animation.cancel());
//     });
//     document.addEventListener("focusin", () => {
//       entranceAnimations.forEach(animation => {
//         if (animation.effect.target.contains(document.activeElement)) animation.cancel();
//       });
//     });
//   }

//   const toggle = document.querySelector(".menu-toggle");
//   const menu = document.querySelector(".mobile-menu");
//   const toggleMenu = (open) => {
//     toggle.setAttribute("aria-expanded", String(open));
//     toggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
//     menu.hidden = !open;
//     document.body.classList.toggle("menu-open", open);
//     toggle.innerHTML = `<i data-lucide="${open ? "x" : "menu"}" aria-hidden="true"></i>`;
//     if (window.lucide) window.lucide.createIcons();
//   };

//   toggle.addEventListener("click", () => toggleMenu(toggle.getAttribute("aria-expanded") !== "true"));
//   menu.querySelectorAll("a").forEach((link) => link.addEventListener("click", () => toggleMenu(false)));
//   document.addEventListener("keydown", (event) => {
//     if (event.key === "Escape" && !menu.hidden) { toggleMenu(false); toggle.focus(); }
//   });
//   window.addEventListener("resize", () => { if (window.innerWidth > 980) toggleMenu(false); });

//   document.getElementById("trip-form")?.addEventListener("submit", async (event) => {
//     event.preventDefault();
//     const form = event.currentTarget;
//     if (form.getAttribute("aria-busy") === "true") return;

//     form.querySelectorAll("input[type=text], input[type=email], input[type=tel], textarea").forEach(field => {
//       field.value = field.value.trim();
//     });
//     if (!form.reportValidity()) return;

//     const status = form.querySelector("#form-status");
//     const button = form.querySelector("button[type=submit]");
//     const label = button.querySelector("[data-submit-label]");
//     const showStatus = (message, state) => {
//       status.textContent = message;
//       status.dataset.state = state;
//     };

//     if (window.location.protocol === "file:") {
//       showStatus("Please use the website to send your enquiry, or email classicjourneys.pk@gmail.com directly.", "error");
//       return;
//     }

//     const data = new FormData(form);
//     // Keep the current selection when clearing a successfully submitted enquiry.
//     const selectedService = data.get("service");
//     data.set("date", data.get("date") || "Flexible");
//     data.set("notes", data.get("notes") || "No additional details");
//     data.set("_replyto", data.get("email"));
//     data.set("_url", window.location.origin + window.location.pathname);

//     form.setAttribute("aria-busy", "true");
//     button.disabled = true;
//     label.textContent = "Sending…";
//     showStatus("Sending your enquiry…", "pending");
//     const controller = new AbortController();
//     const timeout = window.setTimeout(() => controller.abort(), 30000);

//     try {
//       const response = await fetch(form.dataset.emailEndpoint, {
//         method: "POST",
//         headers: { Accept: "application/json" },
//         body: data,
//         signal: controller.signal
//       });
//       const result = await response.json();
//       if (!response.ok || (result.success !== true && result.success !== "true")) {
//         throw new Error("Submission not accepted");
//       }
//       // An activation response is not confirmation that an enquiry was emailed.
//       if (/activat|confirm.*email|verify.*email/i.test(result.message || "")) {
//         throw new Error("Email activation required");
//       }
//       form.reset();
//       if (service && selectedService) service.value = selectedService;
//       showStatus("Thank you! Your enquiry has been submitted. Our team will reply to the email you provided.", "success");
//       status.focus({ preventScroll: true });
//     } catch (error) {
//       showStatus(error.name === "AbortError"
//         ? "We couldn't confirm your submission in time. Your details are still here. Please try again or email classicjourneys.pk@gmail.com."
//         : "We couldn't confirm your submission. Your details are still here. Please try again or email classicjourneys.pk@gmail.com.", "error");
//     } finally {
//       window.clearTimeout(timeout);
//       form.removeAttribute("aria-busy");
//       button.disabled = false;
//       label.textContent = "Send enquiry";
//     }
//   });

//   document.getElementById("year").textContent = new Date().getFullYear();
// });
