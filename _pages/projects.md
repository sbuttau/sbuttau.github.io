---
layout: page
title: projects
permalink: /projects/
description:
nav: true
nav_order: 3
---

<style>
  /* the page title stays in the menu and the browser tab, but is not shown on the page */
  .post-header { display: none; }
  .past-projects { margin-top: 2.5em; }
  .past-projects__intro { margin: 0 0 2em; }
  .past-project__year {
    display: inline-block;
    margin: 0 0 0.5em;
    padding: 0.1em 0.65em;
    border-radius: 999px;
    background: var(--global-theme-color);
    color: var(--global-bg-color);
    font-size: 0.8em;
    font-weight: 600;
    letter-spacing: 0.03em;
  }
  .past-project { display: flex; gap: 1.5em; align-items: flex-start; margin: 0 0 2.5em; }
  .past-project__image { flex: 0 0 38%; }
  .past-project__image img { display: block; width: 100%; border-radius: 6px; border: 1px solid rgba(127, 127, 127, 0.25); }
  .past-project__body { flex: 1; min-width: 0; }
  .past-project__title { margin: 0 0 0.25em; font-size: 1.1em; line-height: 1.3; }
  .past-project__meta { margin: 0 0 0.75em; font-size: 0.75em; opacity: 0.75; }
  .past-project__summary p { margin: 0 0 0.6em; font-size: 0.85em; }
  .past-project__citation { margin: 0 0 0.6em; font-size: 0.75em; opacity: 0.85; }
  .past-project__links { margin: 0; font-size: 0.8em; }
  .past-project__links a { margin-right: 1em; }
  @media (max-width: 600px) {
    .past-project { flex-direction: column; }
    .past-project__image { flex-basis: auto; width: 100%; }
  }
</style>

{% assign projects = site.projects | sort: "importance" %}

<div class="past-projects">
<p class="past-projects__intro">A selection of projects from my studies and PhD coursework.</p>
{% for project in projects %}

<div class="past-project">
  {% if project.image %}
  <div class="past-project__image">
    <img src="{{ project.image | prepend: 'assets/img/' | relative_url }}" alt="{{ project.image_alt }}" loading="lazy">
  </div>
  {% endif %}
  <div class="past-project__body">
    {% if project.year %}<span class="past-project__year">{{ project.year }}</span>{% endif %}
    <h2 class="past-project__title">{{ project.title }}</h2>
    {% if project.meta %}<p class="past-project__meta">{{ project.meta }}</p>{% endif %}
    <div class="past-project__summary">{{ project.summary | markdownify }}</div>
    {% if project.citation %}<p class="past-project__citation">{{ project.citation }}</p>{% endif %}
    {% if project.links %}
    <p class="past-project__links">
      {% for link in project.links %}{% assign first_char = link.url | slice: 0 %}<a href="{% if first_char == '/' %}{{ link.url | relative_url }}{% else %}{{ link.url }}{% endif %}">{{ link.label }} <i class="fa-solid fa-arrow-up-right-from-square" aria-hidden="true"></i></a>{% endfor %}
    </p>
    {% endif %}
  </div>
</div>
{% endfor %}
</div>
