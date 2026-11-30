# AutoBlog

A responsive car blog website with car reviews, maintenance guides and automotive news.
Built with plain **HTML, CSS and JavaScript**, with no frameworks or build tools.

**Live site:** https://mcysanchez8.github.io/autowebsite/

> Created as a school performance task. AutoBlog is a student project and is not
> affiliated with any car manufacturer or news outlet mentioned on the site.

## Pages

| Page | What's on it |
|---|---|
| **Home** | Welcome section and quick links to every part of the site |
| **Cars** | A guide to electric cars: performance, charging, safety and sustainability |
| **Maintenance** | Refueling and body-repair guides plus a routine maintenance checklist |
| **Reviews** | Five car reviews with type filters and a side-by-side comparison table |
| **News** | Recent automotive industry headlines |
| **About Us** | About the blog and the project |

## Features

- **Responsive layout:** CSS Grid and Flexbox adapt from phones to wide screens, with a collapsible mobile menu
- **One shared stylesheet:** colours, spacing and fonts are set once with CSS custom properties
- **Accessibility:** semantic HTML, skip link, visible keyboard focus, `aria-current` on the active page, descriptive alt text, readable contrast and reduced motion support
- **Interactive review filters:** filter by SUV, sedan, coupe or electric; works without JavaScript too (all reviews show)
- **Performance:** lazy-loaded images with fixed dimensions to avoid layout shift, and a preloaded hero image
- **SEO and sharing:** unique titles and descriptions per page, Open Graph and Twitter Card tags, and a custom 404 page

## Project structure

```
├── index.html          Home
├── cars.html
├── maintenance.html
├── reviews.html
├── news.html
├── about.html
├── 404.html            Shown by GitHub Pages for unknown addresses
├── css/styles.css      All styles
├── js/main.js          Mobile menu, review filters, footer year
├── images/
└── tools/              Helper scripts (not part of the website)
    ├── prepare-images.ps1   Resizes photos and updates sizes in the HTML
    ├── set-site-url.ps1     Adds social-sharing tags for the live address
    └── image-checklist.md   Which photos are used where
```

## Run it locally

No installation needed: open `index.html` in a browser.

## Team

- Monserrat
- Perez
- Sanchez
