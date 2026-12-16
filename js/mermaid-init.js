(() => {
  // Zola renders ```mermaid as <pre><code data-lang="mermaid">.
  // Mermaid needs <div class="mermaid">, so transform before initializing.
  document.querySelectorAll("code[data-lang=\"mermaid\"]").forEach((code) => {
    const div = document.createElement("div");
    div.className = "mermaid";
    div.textContent = code.textContent;
    code.closest("pre").replaceWith(div);
  });

  const dark = window.matchMedia("(prefers-color-scheme: dark)").matches;
  mermaid.initialize({ startOnLoad: true, theme: dark ? "dark" : "default" });
})();
