# frozen_string_literal: true

require "rails/generators"

require "rails_icons/herb/catalog"

module RailsIcons
  class HerbGenerator < Rails::Generators::Base
    source_root File.expand_path("templates", __dir__)

    desc "Write the Herb manifest and custom rule for validating icon names."

    def write_manifest
      create_file RailsIcons::Herb::Catalog::MANIFEST_PATH, catalog.content

      catalog.warnings.each { |warning| say_status :skip, warning }
    end

    def write_rule
      copy_file "rails-icons.mjs", RailsIcons::Herb::Catalog::RULE_PATH
    end

    def print_instructions
      say ""
      say "Herb files written. To enable icon validation:"
      say "  1. Run the linter: npx @herb-tools/linter app/views"
      say "  2. Commit .herb/icons.json and .herb/rules/rails-icons.mjs"
      say ""
      say "The language server picks up the custom rule automatically. Missing icons fail the linter by default."
      say "Re-run this generator after syncing icons or upgrading Rails Icons."
    end

    private

    def catalog
      @catalog ||= RailsIcons::Herb::Catalog.new(root: destination_root)
    end
  end
end
