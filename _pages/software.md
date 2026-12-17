---
layout: page
title: Software
permalink: /software/
description: Software from my research. Each card links to its code repository.
nav: true
nav_order: 4
---

<!-- Based on al-folio's _pages/projects.md (vertical cards, two per row). The cards come from
     _projects/, ordered by importance. -->

<div class="projects">
  <div class="row row-cols-1 row-cols-md-2">
  {% assign sorted_projects = site.projects | sort: "importance" %}
  {% for project in sorted_projects %}
    {% include projects.liquid %}
  {% endfor %}
  </div>
</div>
