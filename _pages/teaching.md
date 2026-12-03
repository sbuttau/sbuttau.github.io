---
layout: page
permalink: /teaching/
title: teaching
description:
nav: true
nav_order: 6
---

<style>
  /* the page title stays in the menu and the browser tab, but is not shown on the page */
  .post-header { display: none; }

  .teaching { margin-top: 2.5em; }
  .teaching-section { margin: 0 0 2.75em; }
  .teaching-section__title {
    display: flex;
    align-items: center;
    gap: 0.6em;
    margin: 0 0 1em;
    padding-bottom: 0.5em;
    border-bottom: 1px solid var(--global-divider-color);
    font-size: 1.25em;
    font-weight: 400;
  }
  .teaching-section__title i { color: var(--global-theme-color); font-size: 0.85em; width: 1.2em; text-align: center; }

  .teaching-item {
    padding: 1.1em 1.25em;
    border: 1px solid var(--global-divider-color);
    border-left: 3px solid var(--global-theme-color);
    border-radius: 6px;
  }
  .teaching-item__when {
    display: inline-block;
    margin: 0 0 0.5em;
    padding: 0.1em 0.65em;
    border-radius: 999px;
    background: var(--global-theme-color);
    color: var(--global-bg-color);
    font-size: 0.75em;
    font-weight: 600;
    letter-spacing: 0.03em;
  }
  .teaching-item__title { margin: 0 0 0.2em; font-size: 1.05em; font-weight: 600; line-height: 1.35; }
  .teaching-item__meta { margin: 0 0 0.6em; font-size: 0.85em; color: var(--global-text-color-light); }
  .teaching-item__text { margin: 0 0 0.8em; font-size: 0.92em; }
  .teaching-item > :last-child { margin-bottom: 0; }
  .teaching-item__button {
    display: inline-flex;
    align-items: center;
    gap: 0.45em;
    padding: 0.3em 0.9em;
    border: 1px solid var(--global-theme-color);
    border-radius: 999px;
    color: var(--global-theme-color);
    font-size: 0.85em;
    text-decoration: none;
  }
  .teaching-item__button:hover { background: var(--global-theme-color); color: var(--global-bg-color); text-decoration: none; }
</style>

<div class="teaching">

  <section class="teaching-section">
    <h2 class="teaching-section__title"><i class="fa-solid fa-person-chalkboard" aria-hidden="true"></i>Seminars</h2>
    <div class="teaching-item">
      <span class="teaching-item__when">Jan 2026</span>
      <h3 class="teaching-item__title">3D Vision-Language</h3>
      <p class="teaching-item__meta">Computer Vision and Cognitive Systems course · University of Padua</p>
      <p class="teaching-item__text">
        An overview of vision-language understanding in 3D: from 2D to 3D, 3D visual grounding, open challenges and emerging trends.
      </p>
      <a class="teaching-item__button" href="{{ '/assets/pdf/3D-Vision-Language-CVCS-2026.pdf' | relative_url }}">
        <i class="fa-regular fa-file-pdf" aria-hidden="true"></i>Slides (PDF)
      </a>
    </div>
  </section>

  <section class="teaching-section">
    <h2 class="teaching-section__title"><i class="fa-solid fa-chalkboard" aria-hidden="true"></i>Teaching Assistant</h2>
    <div class="teaching-item">
      <span class="teaching-item__when">A.Y. 2025/26</span>
      <h3 class="teaching-item__title">Introduction to Machine Learning</h3>
      <p class="teaching-item__meta">University of Padua</p>
    </div>
  </section>

  <section class="teaching-section">
    <h2 class="teaching-section__title"><i class="fa-solid fa-user-graduate" aria-hidden="true"></i>Mentoring</h2>
    <div class="teaching-item">
      <span class="teaching-item__when">2026</span>
      <h3 class="teaching-item__title">Probing diverse 3D encoder representations for 3D scene understanding</h3>
      <p class="teaching-item__meta">MSc thesis (Frances Ferrabee)· University of Padua · co-supervised with Prof. Lamberto Ballan</p>
    </div>
  </section>

</div>
