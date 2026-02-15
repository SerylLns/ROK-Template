require "capybara/rspec"

# Helper to render Phlex components in specs
module PhlexTestHelper
  def render_component(component)
    rendered = component.call
    Capybara.string(rendered)
  end
end

RSpec.configure do |config|
  config.include PhlexTestHelper, type: :component
end
