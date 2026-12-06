---
layout: page
permalink: /lab/
redirect_from:
  - /group/
title: lab
description: The Computational Social Listening Lab at the University of Pennsylvania.
nav: true
nav_order: 4
---

## Computational Social Listening Lab

The **[Computational Social Listening Lab](https://csl-lab-upenn.github.io/)** develops machine learning and NLP methods to measure health behaviors, disparities, and outcomes across cultures and communities. We use large-scale digital data -- social media, electronic health records, online reviews, and smartphone interactions -- to uncover insights that improve health outcomes and reduce health disparities.

[Explore our research questions](/projects/) · [Meet the team](#current-members) · [Interested in joining?](#interested-in-joining)

---

### Current Members

<div class="row row-cols-2 row-cols-sm-3 row-cols-md-4 justify-content-center lab-members">
{% for member in site.data.lab-members %}
{% assign name_parts = member.name | split: " " %}
{% capture member_initials %}{{ name_parts.first | slice: 0 }}{% if name_parts.size > 1 %}{{ name_parts.last | slice: 0 }}{% endif %}{% endcapture %}
<div class="col lab-member">
  <div class="member-avatar" data-initials="{{ member_initials | strip }}">
    {% if member.image %}<img src="{{ member.image }}" alt="{{ member.name }}" loading="lazy" onerror="this.remove()">{% endif %}
  </div>
  <div class="member-name">{{ member.name }}</div>
  <div class="member-role">{{ member.role }}</div>
</div>
{% endfor %}
</div>

---

### Interested in joining?

A good way to get to know the lab is to pick a [research area](/projects/), explore one of the [interactive papers](/demos/) and think about the open question at the end of the area page. Students and postdocs lead much of this work. Recent first-author papers by lab members include [medication side effects on Reddit](/demos/glp-1-reports/) (*Nature Health*), [AI negotiations under deadlines](/demos/ai-deadlines/) (EMNLP) and [counseling practice for community health workers](/demos/health-worker-roleplay/).

**When you write**, a short, specific email works best. Say who you are and what role you are looking for, attach your CV, and name one paper or interactive you read and a question you would like to pursue.

- **Current Penn students** (undergraduate and master's) interested in research assistant roles: email your CV and academic transcript to {% include email.liquid %}. The [lab site](https://csl-lab-upenn.github.io/team/) has more on research assistant positions.
- **Prospective PhD students**: applications go through Penn. [Penn Engineering's doctoral admissions guide](https://gradadm.engineering.upenn.edu/how-to-apply/) has the requirements and dates.
- **Postdocs, visitors and collaborators**: write to {% include email.liquid %} with your CV and a paragraph on what you would like to work on.

**Where people go next.** Lab alumni have moved to research and industry roles at Microsoft AI, the NIH, Amazon, Meta and Google, and to graduate programs at Carnegie Mellon, UC San Diego and the University of Washington. The [lab team directory](https://csl-lab-upenn.github.io/team/) lists member profiles and alumni placements.
