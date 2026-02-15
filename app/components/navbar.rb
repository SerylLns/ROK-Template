# frozen_string_literal: true

class Navbar < Base
  def initialize(brand: "App", nav_items: [])
    @brand = brand
    @nav_items = nav_items
  end

  def view_template
    header(class: "border-b border-border sticky top-0 z-50 bg-surface/95 backdrop-blur supports-[backdrop-filter]:bg-surface/60") do
      nav(class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-14 flex items-center gap-4") do
        brand_link
        div(class: "flex-1 max-w-xl") { render SearchBox.new(compact: true) }
        nav_links
        theme_toggle
      end
    end
  end

  private

  def brand_link
    a(href: "/", class: "flex items-center gap-2 text-accent font-bold text-lg shrink-0") do
      render Lucide::Gem.new(class: "w-5 h-5")
      span { @brand }
    end
  end

  def nav_links
    return if @nav_items.empty?

    div(class: "hidden md:flex items-center gap-4 text-sm text-text-muted") do
      @nav_items.each do |item|
        a(href: item[:href], class: "hover:text-text transition-colors") { item[:label] }
      end
    end
  end

  def theme_toggle
    button(
      type: "button",
      class: "p-2 rounded-lg hover:bg-surface-overlay transition-colors text-text-muted hover:text-text",
      data: { action: "theme#toggle" },
      aria_label: "Toggle theme"
    ) do
      render Lucide::Sun.new(class: "w-4 h-4 block", data: { theme: "dark-icon" })
      render Lucide::Moon.new(class: "w-4 h-4 hidden", data: { theme: "light-icon" })
    end
  end
end
