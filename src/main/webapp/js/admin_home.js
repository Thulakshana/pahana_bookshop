document.addEventListener("DOMContentLoaded", () => {
    // Simple interactive effect: highlight active sidebar link
    const navLinks = document.querySelectorAll(".sidebar .nav-link");
    navLinks.forEach(link => {
        link.addEventListener("click", () => {
            navLinks.forEach(l => l.classList.remove("active"));
            link.classList.add("active");
        });
    });

    // Simulate real-time data update (demo only)
    setInterval(() => {
        const revenue = document.querySelector(".dashboard-card:nth-child(4) p");
        const randomRevenue = (2000 + Math.floor(Math.random() * 1000)).toLocaleString();
        revenue.textContent = `$${randomRevenue}`;
    }, 5000);
});
/**
 * 
 */