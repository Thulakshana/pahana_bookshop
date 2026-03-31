// Smooth scrolling and small visual enhancements
document.addEventListener("DOMContentLoaded", () => {
    const links = document.querySelectorAll("a.nav-link");
    links.forEach(link => {
        link.addEventListener("click", e => {
            if (link.getAttribute("href").startsWith("#")) {
                e.preventDefault();
                document.querySelector(link.getAttribute("href"))
                    .scrollIntoView({ behavior: "smooth" });
            }
        });
    });

    // Example interactive effect: Highlight navbar on scroll
    window.addEventListener("scroll", () => {
        const header = document.querySelector("header");
        if (window.scrollY > 50) {
            header.classList.add("shadow-lg");
        } else {
            header.classList.remove("shadow-lg");
        }
    });
});
/**
 * 
 */