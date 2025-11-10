---
layout: default
title: Interactive Floorplan
---

{% assign svg_path = "https://upload.wikimedia.org/wikipedia/commons/5/5c/Simple_world_map.svg" %}

<p>
  Embed SVG diagrams with zoom, pan, and keyboard controls using the
  <code>{% raw %}{% svg_viewer %}{% endraw %}</code> Liquid tag supplied by this gem.
</p>

{% svg_viewer
  src="{{ svg_path }}"
  height="70vh"
  zoom="130"
  controls_position="bottom"
  controls_buttons="compact,aligncenter,zoom_in,zoom_out,reset,center"
  caption="SCROLL or pinch to zoom, DRAG to pan."
%}

<p>
  Configure defaults globally in <code>_config.yml</code> or craft per-instance overrides.
  Visit <code>/svg-viewer/preset-builder/</code> to generate Liquid tags and YAML snippets.
</p>

