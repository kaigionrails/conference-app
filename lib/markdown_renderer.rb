# frozen_string_literal: true

# Renders the Markdown that speakers and attendees write (talk abstracts, bios,
# profile descriptions) as HTML. The result is not sanitized.
module MarkdownRenderer
  # Commonmarker 3 renders plain CommonMark by default. These are the defaults
  # of Commonmarker 2, which the existing texts were written against: GFM
  # extensions, hard line breaks, heading anchors and syntax highlighting.
  COMMONMARKER = Commonmarker.new(
    options: {
      render: {hardbreaks: true, github_pre_lang: true, width: 80, escaped_char_spans: true},
      extension: {strikethrough: true, table: true, autolink: true, tasklist: true, shortcodes: true, header_ids: ""}
    },
    plugins: {syntax_highlighter: {theme: "base16-ocean.dark"}}
  ) #: Commonmarker

  # @rbs markdown: String
  # @rbs return: String
  def self.to_html(markdown)
    COMMONMARKER.to_html(markdown)
  end
end
