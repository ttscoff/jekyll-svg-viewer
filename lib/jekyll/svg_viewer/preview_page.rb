require_relative "config"

module Jekyll
  module SvgViewer
    class PreviewPage
      TEMPLATE_PATH = File.expand_path("../../../assets/svg-viewer/preview/index.html", __dir__)

      class << self
        def register(_site)
          return if hook_registered?

          @hook_registered = true

          Jekyll::Hooks.register :site, :post_read do |site|
            add_preview_page(site)
          end
        end

        private

        def hook_registered?
          @hook_registered ||= false
        end

        def add_preview_page(site)
          return unless File.exist?(TEMPLATE_PATH)

          runtime = site.config["svg_viewer_runtime"] ||= {}
          return if runtime["preview_page_registered"]

          site.pages << new_page(site)
          runtime["preview_page_registered"] = true
        end

        def new_page(site)
          config = Jekyll::SvgViewer::Config.for(site)
          data = {
            "layout" => nil,
            "title" => "SVG Viewer Preset Builder",
            "permalink" => "/svg-viewer/preset-builder/",
            "svg_viewer_defaults" => config["defaults"]
          }

          content = File.read(TEMPLATE_PATH)
          PageWithoutAFile.new(site, site.source, "svg-viewer/preset-builder", "index.html").tap do |page|
            page.data = data
            page.content = content
          end
        end
      end
    end
  end
end

