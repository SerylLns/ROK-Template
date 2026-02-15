# frozen_string_literal: true

class Base < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include RubyUI
  include Chartkick::Helper

  Lucide = PhlexIcons::Lucide

  if Rails.env.development?
    def before_template
      comment { "Component: #{self.class.name}" }
      super
    end
  end
end
