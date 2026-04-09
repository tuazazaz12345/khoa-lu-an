// Medical Card Hover Effect
function initMedicalHover() {
  const cards = document.querySelectorAll(".product-card");
  cards.forEach((card) => {
    card.addEventListener("mousemove", (e) => {
      const { left, top, width, height } = card.getBoundingClientRect();
      const x = (e.clientX - left) / width;
      const y = (e.clientY - top) / height;

      const rotateY = (x - 0.5) * 15;
      const rotateX = (y - 0.5) * -15;

      card.style.transform = `perspective(900px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale3d(1.04,1.04,1.04)`;
      card.style.transition = "none";
    });

    card.addEventListener("mouseleave", () => {
      card.style.transform =
        "perspective(900px) rotateX(0) rotateY(0) scale3d(1,1,1)";
      card.style.transition = "all 0.25s ease";
    });
  });
}

// Medical Quote Generator
const quotes = [
  { text: "Thiết bị y tế chính xác giúp bảo vệ sức khỏe cộng đồng.", author: "Ngành Y tế" },
  { text: "Chất lượng y tế là nền tảng của sự an toàn.", author: "WHO" },
  { text: "Chăm sóc sức khỏe bắt đầu từ thiết bị đáng tin cậy.", author: "Medical Care" },
  { text: "Công nghệ y tế hiện đại cứu sống hàng triệu người mỗi năm.", author: "Health Tech" }
];

function updateQuote() {
  const quoteElement = document.querySelector(".medical-quote");
  if (quoteElement) {
    const randomQuote = quotes[Math.floor(Math.random() * quotes.length)];
    quoteElement.style.opacity = "0";

    setTimeout(() => {
      quoteElement.innerHTML = `
        <p class="quote-text">"${randomQuote.text}"</p>
        <p class="quote-author">- ${randomQuote.author}</p>
      `;
      quoteElement.style.opacity = "1";
    }, 400);
  }
}

// Health Scroll Progress Bar
function initHealthProgress() {
  const progress = document.createElement("div");
  progress.className = "health-progress";
  document.body.appendChild(progress);

  window.addEventListener("scroll", () => {
    const height =
      document.documentElement.scrollHeight -
      document.documentElement.clientHeight;
    const percent = (window.scrollY / height) * 100;
    progress.style.width = percent + "%";
  });
}

// Category Counter Animation
function initCategoryCounters() {
  const counters = document.querySelectorAll(".category-counter");

  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          const target = parseInt(entry.target.getAttribute("data-target"));
          const counter = entry.target;
          let count = 0;

          const updateCount = () => {
            const increment = target / 60;
            if (count < target) {
              count += increment;
              counter.innerText = Math.ceil(count);
              requestAnimationFrame(updateCount);
            } else {
              counter.innerText = target;
            }
          };

          updateCount();
          observer.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.5 }
  );

  counters.forEach((counter) => observer.observe(counter));
}

// Floating Medical Icons Animation
function initFloatingMedical() {
  const floatingContainer = document.querySelector(".floating-medical");
  if (floatingContainer) {
    const icons = ["🩺", "💊", "🧬", "🩻", "🏥", "🧪", "🫀"];

    icons.forEach((icon, index) => {
      const el = document.createElement("span");
      el.className = "floating-medical-icon";
      el.textContent = icon;
      el.style.left = Math.random() * 100 + "%";
      el.style.animationDelay = index * 0.6 + "s";
      floatingContainer.appendChild(el);
    });
  }
}

// Initialize all medical widgets
document.addEventListener("DOMContentLoaded", function () {
  initMedicalHover();
  initHealthProgress();
  initCategoryCounters();
  initFloatingMedical();

  updateQuote();
  setInterval(updateQuote, 5000);
});
