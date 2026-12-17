# frozen_string_literal: true

# Two small fixes to the publication markup that the theme's bib layout produces:
# 1. Each "Bib" toggle is an <a role="button"> without an href, which keyboard users cannot reach.
#    Adding href="#" makes it focusable and usable with Enter; the theme's script
#    (assets/js/common.js) already cancels the default jump.
# 2. arXiv buttons link to http://arxiv.org; they are upgraded to https.
# If the theme's markup changes, this hook simply finds nothing to replace.
Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  next unless doc.output_ext == ".html" && doc.output.include?('class="bibliography"')

  doc.output = doc.output
    .gsub(/<a class="bibtex btn([^"]*)" role="button">/,
          '<a class="bibtex btn\1" role="button" href="#" aria-label="Show BibTeX">')
    .gsub('href="http://arxiv.org/', 'href="https://arxiv.org/')
end
