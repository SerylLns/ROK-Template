# frozen_string_literal: true

# --- RubyUI namespace (shadcn-style UI primitives) ---
# Components live in app/ruby_ui/
module RubyUI
  extend Phlex::Kit
end

Rails.autoloaders.main.inflector.inflect(
  "ruby_ui" => "RubyUI"
)

Rails.autoloaders.main.push_dir(
  Rails.root.join("app/ruby_ui"), namespace: RubyUI
)

Rails.autoloaders.main.collapse(Rails.root.join("app/ruby_ui/*"))
