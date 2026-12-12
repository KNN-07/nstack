// Shared behavior for every page: escaping, copy buttons, install tabs, and reveal-on-scroll.
// A page loads this first, renders its own data with NS.esc, then calls NS.init().
window.NS = (() => {
  const esc = s => String(s).replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;", "'": "&#39;" }[c]));

  function init() {
    document.addEventListener("click", async e => {
      const b = e.target.closest(".cp");
      if (!b) return;
      const text = b.parentElement.querySelector("pre").textContent;
      try { await navigator.clipboard.writeText(text); b.textContent = "Copied"; } catch (err) { b.textContent = "Select it"; }
      setTimeout(() => { b.textContent = "Copy"; }, 1600);
    });

    const tabs = [...document.querySelectorAll("#install [role=tab]")];
    tabs.forEach(t => t.addEventListener("click", () => {
      tabs.forEach(o => {
        const on = o === t;
        o.setAttribute("aria-selected", on);
        document.getElementById(o.getAttribute("aria-controls")).hidden = !on;
      });
    }));
    if (tabs.length && /Win/.test(navigator.platform || navigator.userAgent)) tabs[1].click();

    const reveal = new IntersectionObserver(es => {
      for (const en of es) {
        if (!en.isIntersecting) continue;
        const el = en.target;
        el.classList.add("in");
        if (el.id === "win") el.classList.add("play");
        setTimeout(() => { el.style.transitionDelay = ""; }, 1000);
        reveal.unobserve(el);
      }
    }, { threshold: .15, rootMargin: "0px 0px -40px 0px" });
    document.querySelectorAll(".rv,#rail,#win,#prof .card,.clock").forEach(el => reveal.observe(el));
    document.querySelectorAll(".cards").forEach(g => [...g.children].forEach((c, i) => { c.style.transitionDelay = (i % 4) * 70 + "ms"; }));
  }

  return { esc, init };
})();
