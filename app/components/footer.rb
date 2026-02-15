# frozen_string_literal: true

class Footer < Base
  def initialize(brand: "App", github_url: nil)
    @brand = brand
    @github_url = github_url
  end

  def view_template
    footer(class: "border-t border-border mt-auto") do
      div(class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex items-center justify-between text-xs text-text-faint") do
        div(class: "flex items-center gap-2") do
          span { @brand }
        end

        github_link if @github_url
      end
    end
  end

  private

  def github_link
    a(
      href: @github_url,
      target: "_blank",
      rel: "noopener",
      class: "hover:text-text transition-colors",
      aria_label: "GitHub"
    ) do
      render Lucide::Github.new(class: "w-4 h-4")
    end
  end
end
