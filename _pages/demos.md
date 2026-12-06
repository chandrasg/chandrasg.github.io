---
layout: page
permalink: /demos/
title: interactive papers
description: Compare findings, try a prediction or follow a question back to the original study.
nav: false
---

<div class="research-guide">
  <nav class="research-links research-nav" aria-label="Research navigation">
    <a href="{{ '/projects/' | relative_url }}">← Research areas</a>
    <a href="{{ '/publications/' | relative_url }}">All publications</a>
    <a href="{{ '/resources/' | relative_url }}">Data and code</a>
  </nav>
  <div class="study-filter" hidden>
    <label for="area-filter">Research area</label>
    <select id="area-filter">
      <option value="">All areas</option>
      {% assign areas = site.projects | sort: 'importance' %}
      {% for area in areas %}
        <option value="{{ area.studies | join: ',' }}">{{ area.title | escape }}</option>
      {% endfor %}
    </select>
    <span role="status" aria-live="polite" id="study-count"></span>
  </div>
  {% for item in site.data.interactive_papers %}
    {% assign handle = item[0] %}
    {% include interactive_paper.liquid handle=handle show_area=true %}
  {% endfor %}
</div>

<script>
(() => {
  const control = document.getElementById('area-filter');
  const entries = Array.from(document.querySelectorAll('[data-study]'));
  function filterStudies() {
    const selected = control.value.split(',');
    let visible = 0;
    for (const entry of entries) {
      entry.hidden = Boolean(control.value) && !selected.includes(entry.dataset.study);
      if (!entry.hidden) visible++;
    }
    document.getElementById('study-count').textContent = visible + (visible === 1 ? ' interactive paper' : ' interactive papers');
  }
  control.addEventListener('change', filterStudies);
  window.addEventListener('pageshow', filterStudies);
  filterStudies();
  control.parentElement.hidden = false;
})();
</script>
