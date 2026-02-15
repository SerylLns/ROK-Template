# frozen_string_literal: true

class ApplicationLayout < Phlex::HTML
  include Phlex::Rails::Layout

  def initialize(title: "App", brand: "App", nav_items: [], github_url: nil)
    @title = title
    @brand = brand
    @nav_items = nav_items
    @github_url = github_url
  end

  def view_template
    doctype
    html(class: "dark", lang: "en") do
      head do
        title { @title }
        meta(charset: "utf-8")
        meta(name: "viewport", content: "width=device-width, initial-scale=1")
        csrf_meta_tags
        csp_meta_tag
        stylesheet_link_tag "tailwind", data_turbo_track: "reload"
        stylesheet_link_tag "application", data_turbo_track: "reload"
        javascript_importmap_tags
      end

      body(
        class: "bg-surface text-text min-h-screen flex flex-col antialiased",
        data: { controller: "theme keyboard" }
      ) do
        render Navbar.new(brand: @brand, nav_items: @nav_items)
        main(class: "flex-1") { yield }
        render Footer.new(brand: @brand, github_url: @github_url)
      end
    end
  end
end
