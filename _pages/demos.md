---
layout: page
permalink: /demos/
title: interactive research
description: Compare findings, try a prediction or follow a question back to the original study.
nav: false
---

<div class="research-guide">
  <nav class="research-links research-nav" aria-label="Research navigation">
    <a href="{{ '/projects/' | relative_url }}">← Research areas</a>
    <a href="{{ '/publications/' | relative_url }}">All publications</a>
    <a href="{{ '/resources/' | relative_url }}">Data and code</a>
  </nav>
  {% for item in site.data.interactive_papers %}
    {% assign handle = item[0] %}
    {% include interactive_paper.liquid handle=handle show_area=true %}
  {% endfor %}
</div>
