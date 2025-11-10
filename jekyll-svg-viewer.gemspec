require_relative "lib/jekyll/svg_viewer/version"

Gem::Specification.new do |spec|
  spec.name          = "jekyll-svg-viewer"
  spec.version       = Jekyll::SvgViewer::VERSION
  spec.authors       = ["Brett Terpstra"]
  spec.email         = ["brett@brettterpstra.com"]

  spec.summary       = "Liquid tag and preset builder for embedding interactive SVG viewers in Jekyll sites."
  spec.description   = "Port of the WP SVG Viewer frontend packaged as a Jekyll plugin gem with configurable defaults, localized UI strings, and an optional preset builder page."
  spec.homepage      = "https://github.com/ttscoff/wp-svg-viewer"
  spec.license       = "MIT"

  spec.files         = Dir.chdir(__dir__) do
    Dir["lib/**/*.rb"] +
      Dir["assets/svg-viewer/**/*"] +
      %w[README.md LICENSE.txt]
  end
  spec.bindir        = "exe"
  spec.executables   = []
  spec.require_paths = ["lib"]

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/ttscoff/wp-svg-viewer"

  spec.add_dependency "jekyll", ">= 4.0", "< 5.0"
  spec.add_dependency "liquid", ">= 4.0"
end

