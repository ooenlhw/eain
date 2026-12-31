# eain — résumé and portfolio

Personal website for Eaindra Naing, a Flutter developer. It brings together a current résumé, an introduction to her working approach, contact details, and interactive previews of university projects.

**Live site:** [ooenlhw.github.io/eain](https://ooenlhw.github.io/eain/)

**Repository:** [github.com/ooenlhw/eain](https://github.com/ooenlhw/eain)

## Pages

- [Home](https://ooenlhw.github.io/eain/) — introduction and links to the résumé and portfolio.
- [2027 résumé](https://ooenlhw.github.io/eain/eain-2027-flutter.html) — Flutter experience and skills.
- [Portfolio](https://ooenlhw.github.io/eain/portfolio/portfolio.html) — approach, background, projects, and contact details.

The portfolio links to six separately hosted **static project demos**. They use sample data and browser-side interactions to preview the projects; they do not run the original applications' backends.

## Run locally

Open `index.html` in a browser, or serve this repository directory with a local static server:

```sh
python3 -m http.server 8000
```

Then visit `http://localhost:8000/`.

## Publishing

GitHub Pages publishes this repository from **`main` → `/ (root)`**. Pushing a commit to `main` starts a Pages deployment; its progress appears in the repository's **Actions** tab. The project demos have their own public demo-only repositories and Pages deployments.
