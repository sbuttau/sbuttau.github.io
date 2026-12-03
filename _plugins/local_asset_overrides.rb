# frozen_string_literal: true

require "set"

# Make local copies of plugin-owned static assets win deterministically.
#
# Some al-* gems (al_folio_cv, al_search) add their assets to site.static_files
# from a generator. When this site has its own file at the same path (a local
# override, tracked in .al-folio-overrides.yml), both files target the same
# destination and Jekyll writes whichever comes last ("Conflict: The following
# destination is shared by multiple files"). On a clean build that is the gem's
# copy, so the local override is silently lost.
#
# This generator runs after the gems' generators and drops the gem's copy
# whenever the site has its own file at the same URL.
module LocalAssetOverrides
  class Generator < Jekyll::Generator
    safe true
    priority :lowest

    def generate(site)
      source = File.expand_path(site.source)
      vendor = File.join(source, "vendor")

      # A file belongs to the site when it lives in the source tree (outside
      # vendor/, where CI may install gems). Gem assets live in the gem's own dir.
      site_owned = lambda do |file|
        path = File.expand_path(file.path)
        path.start_with?("#{source}/") && !path.start_with?("#{vendor}/")
      end
      # Gems register URLs without the leading slash ("assets/css/x.css").
      normalize = ->(url) { "/#{url.to_s.sub(%r{\A/+}, "")}" }

      local_urls = site.static_files.select(&site_owned).map { |f| normalize.call(f.url) }.to_set

      site.static_files.reject! do |file|
        next false if site_owned.call(file) || !local_urls.include?(normalize.call(file.url))

        Jekyll.logger.info "Local override:", "#{normalize.call(file.url)} (dropping #{file.class})"
        true
      end
    end
  end
end
