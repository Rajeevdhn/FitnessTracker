document.addEventListener("DOMContentLoaded", () => {

    // Set today's date as default for workout date input
    const workoutDate = document.getElementById("workout-date");
    if (workoutDate) {
        workoutDate.value = new Date().toISOString().split("T")[0];
    }

    // Animate stat cards on load
    const statVals = document.querySelectorAll(".stat-val");
    statVals.forEach(el => {
        const end = parseFloat(el.textContent.replace(/,/g, "")) || 0;
        if (end === 0) return;
        let start = 0;
        const duration = 1200;
        const step = Math.ceil(end / (duration / 16));
        const timer = setInterval(() => {
            start = Math.min(start + step, end);
            el.textContent = Math.round(start).toLocaleString();
            if (start >= end) clearInterval(timer);
        }, 16);
    });

    // Fade-in animation for glass cards
    const cards = document.querySelectorAll(".glass-card");
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = "1";
                entry.target.style.transform = "translateY(0)";
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.1 });

    cards.forEach(card => {
        card.style.opacity = "0";
        card.style.transform = "translateY(20px)";
        card.style.transition = "opacity 0.5s ease, transform 0.5s ease";
        observer.observe(card);
    });

    // Trainer card hover tilt effect
    const trainerCards = document.querySelectorAll(".trainer-card");
    trainerCards.forEach(card => {
        card.addEventListener("mousemove", (e) => {
            const rect = card.getBoundingClientRect();
            const x = e.clientX - rect.left - rect.width / 2;
            const y = e.clientY - rect.top - rect.height / 2;
            card.style.transform = `translateY(-8px) rotateX(${-y / 30}deg) rotateY(${x / 30}deg)`;
        });
        card.addEventListener("mouseleave", () => {
            card.style.transform = "translateY(0) rotateX(0) rotateY(0)";
        });
    });

    // Highlight active nav link based on scroll position
    const sections = document.querySelectorAll("section[id]");
    const navLinks = document.querySelectorAll(".nav-item a");
    window.addEventListener("scroll", () => {
        let current = "";
        sections.forEach(sec => {
            if (window.scrollY >= sec.offsetTop - 100) {
                current = sec.getAttribute("id");
            }
        });
        navLinks.forEach(link => {
            link.style.color = "";
            if (link.getAttribute("href") === `#${current}`) {
                link.style.color = "var(--primary)";
            }
        });
    });

});
