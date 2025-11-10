require "jekyll"

require_relative "jekyll/svg_viewer"

Jekyll::Hooks.register :site, :after_init do |site|
  Jekyll::SvgViewer::AssetManager.register(site)
  Jekyll::SvgViewer::PreviewPage.register(site)
end

Liquid::Template.register_tag("svg_viewer", Jekyll::SvgViewer::Tag)

