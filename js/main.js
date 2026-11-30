// AutoBlog — small enhancements. The site works without JavaScript;
// these only improve the experience. (The 'js' class is added inline in <head>
// so the mobile menu is hidden before the page first paints.)

/* ---------- Mobile menu ---------- */
const toggle = document.querySelector('.menu-toggle');
const nav = document.getElementById('site-nav');

function setMenu(open) {
    nav.classList.toggle('is-open', open);
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Close menu' : 'Open menu');
    toggle.textContent = open ? '✕' : '☰';
}

if (toggle && nav) {
    toggle.addEventListener('click', () => {
        setMenu(!nav.classList.contains('is-open'));
    });

    // Close on Escape and return focus to the button
    document.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && nav.classList.contains('is-open')) {
            setMenu(false);
            toggle.focus();
        }
    });

    // Close when tapping a link or anywhere outside the header
    nav.addEventListener('click', (event) => {
        if (event.target.closest('a')) setMenu(false);
    });
    document.addEventListener('click', (event) => {
        if (!event.target.closest('.site-header')) setMenu(false);
    });
}

/* ---------- Footer year ---------- */
const year = document.getElementById('year');
if (year) year.textContent = new Date().getFullYear();

/* ---------- Review filters (reviews.html) ---------- */
const filterButtons = document.querySelectorAll('[data-filter]');
const reviewCards = document.querySelectorAll('[data-types]');
const filterStatus = document.getElementById('filter-status');

filterButtons.forEach((button) => {
    button.addEventListener('click', () => {
        const filter = button.dataset.filter;
        let shown = 0;

        filterButtons.forEach((b) => b.setAttribute('aria-pressed', String(b === button)));
        reviewCards.forEach((card) => {
            const match = filter === 'all' || card.dataset.types.split(' ').includes(filter);
            card.hidden = !match;
            if (match) shown++;
        });

        if (filterStatus) {
            filterStatus.textContent = `Showing ${shown} of ${reviewCards.length} reviews`;
        }
    });
});
