# Fills {{version}} into the CDN URLs under third_party_libraries in _config.yml.
# Replaces the jekyll-3rd-party-libraries gem, which required a css_parser release
# with known vulnerabilities. The gem's download mode is not reproduced: this site
# loads these libraries from their CDNs.
Jekyll::Hooks.register :site, :after_init do |site|
  libraries = site.config['third_party_libraries']
  next unless libraries

  if libraries['download']
    raise Jekyll::Errors::FatalException, 'third_party_libraries.download is not supported; set it to false'
  end

  libraries.each do |name, library|
    next if name == 'download'

    fill = lambda do |value|
      case value
      when Hash then value.transform_values { |v| fill.call(v) }
      when String then value.gsub('{{version}}', library['version'].to_s)
      else value
      end
    end
    library['url'] = fill.call(library['url'])
  end
end
