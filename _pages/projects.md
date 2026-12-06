---
layout: page
title: research
permalink: /projects/
description: We study how people express distress, make health decisions and respond to social norms. We also test how well AI captures those differences across communities.
nav: true
nav_order: 2
---

<div class="research-guide">
  <nav class="research-links research-nav" aria-label="Explore research">
    <a href="#areas">Research areas</a>
    <a href="{{ '/demos/' | relative_url }}">Interactive papers</a>
    <a href="{{ '/publications/' | relative_url }}">All publications</a>
    <a href="{{ '/lab/#interested-in-joining' | relative_url }}">Join the lab</a>
  </nav>
  {% assign feature = site.data.interactive_papers.chatbots %}
  <section class="research-feature">
    <div>
      <p class="research-credit">Featured study · {{ feature.credit }}</p>
      <h2>What counts as evidence that a chatbot helps?</h2>
      <p>In our review of mental health chatbots, computer scientists often evaluated the replies a system produced. Medical researchers often asked how people felt after using it.</p>
      <div class="research-links">
        <a href="{{ feature.url | relative_url }}">Explore 136 papers →</a>
        <a href="{{ feature.paper }}">Read the study</a>
      </div>
    </div>
    <figure>
      <figcaption>Studies using automated evaluation</figcaption>
      <div class="research-stat">Computer science <strong>30 of 59</strong></div>
      <div class="research-track" aria-hidden="true"><div style="width: 50.85%"></div></div>
      <div class="research-stat">Medicine <strong>13 of 43</strong></div>
      <div class="research-track" aria-hidden="true"><div style="width: 30.23%"></div></div>
      <p>The bars show the share of studies using automated tests among the 102 model and experiment papers in the 2017–2022 review.</p>
    </figure>
  </section>
  <h2 id="areas">Research areas</h2>
  <div class="research-areas">
    {% assign areas = site.projects | sort: 'importance' %}
    {% for area in areas %}
      <section class="research-area">
        <h3><a href="{{ area.url | relative_url }}">{{ area.title | escape }} →</a></h3>
        <p>{{ area.question | escape }}</p>
        <div class="area-studies">
          {% for handle in area.studies %}
            {% assign study = site.data.interactive_papers[handle] %}
            <a href="{{ study.url | relative_url }}">{{ study.name | escape }}</a>
          {% endfor %}
        </div>
      </section>
    {% endfor %}
  </div>
  <section class="research-reading">
    <h2>Selected papers from 2026</h2>
    <ul>
      <li><a href="https://doi.org/10.1038/s44360-026-00108-y">How people describe medication side effects online</a> · Nature Health</li>
      <li><a href="https://aclanthology.org/2026.woah-1.35/">Gender in multilingual comments from India, Kenya and Nigeria</a> · WOAH</li>
      <li><a href="https://aclanthology.org/2026.emnlp-main.765/">How AI agents negotiate under a deadline</a> · EMNLP</li>
      <li><a href="https://arxiv.org/abs/2611.19075">The geometry of conceptors in neural-activation spaces</a> · November preprint</li>
    </ul>
  </section>
  <aside class="research-question">
    <h2>Interested in working with us?</h2>
    <p>Each research area pairs a study you can explore with a question we’re still working through. Meet the people behind the work and find out how to get in touch.</p>
    <div class="research-links"><a href="{{ '/lab/' | relative_url }}">Meet the lab →</a><a href="{{ '/resources/' | relative_url }}">Find data and code</a></div>
  </aside>
</div>
