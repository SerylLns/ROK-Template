# frozen_string_literal: true

class Pages::Home < Base
  def view_template
    div(class: "max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16") do
      # Hero
      div(class: "text-center space-y-6") do
        h1(class: "text-4xl sm:text-5xl font-bold text-text") { "Welcome" }
        p(class: "text-lg text-text-muted max-w-2xl mx-auto") do
          "Your dark-first Rails 8 starter with Phlex, RubyUI, and Tailwind v4."
        end

        div(class: "max-w-xl mx-auto") do
          render SearchBox.new(placeholder: "Search...")
        end
      end

      # Component showcase
      div(class: "mt-16 space-y-8") do
        h2(class: "text-xl font-semibold text-text") { "Components" }

        div(class: "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4") do
          showcase_card("Button") { render RubyUI::Button.new { "Click me" } }
          showcase_card("Badge") { render RubyUI::Badge.new { "v1.0.0" } }
          showcase_card("Skeleton") { render RubyUI::Skeleton.new(class: "h-4 w-48") }
        end
      end

      # Chart demo
      div(class: "mt-16 space-y-8") do
        h2(class: "text-xl font-semibold text-text") { "Charts" }

        div(class: "grid grid-cols-1 lg:grid-cols-2 gap-6") do
          chart_card("Downloads over time") do
            raw line_chart(
              demo_line_data,
              colors: ["#e11d48", "#3b82f6"],
              library: chart_options
            )
          end

          chart_card("Popular categories") do
            raw pie_chart(
              demo_pie_data,
              colors: %w[#e11d48 #3b82f6 #16a34a #d97706 #8b5cf6],
              library: chart_options
            )
          end
        end
      end
    end
  end

  private

  def showcase_card(title, &block)
    div(class: "bg-surface-raised border border-border rounded-lg p-4 space-y-3") do
      p(class: "text-xs font-mono text-text-muted uppercase tracking-wider") { title }
      div(&block)
    end
  end

  def chart_card(title, &block)
    div(class: "bg-surface-raised border border-border rounded-lg p-6 space-y-4") do
      p(class: "text-sm font-medium text-text-muted") { title }
      div(&block)
    end
  end

  def chart_options
    {
      responsive: true,
      plugins: {
        legend: { labels: { color: "#94a3b8" } }
      },
      scales: {
        x: { ticks: { color: "#64748b" }, grid: { color: "#1e293b" } },
        y: { ticks: { color: "#64748b" }, grid: { color: "#1e293b" } }
      }
    }
  end

  def demo_line_data
    today = Date.today
    [
      { name: "Series A", data: (6.downto(0)).map { |i| [(today - i).strftime("%b %d"), rand(100..500)] } },
      { name: "Series B", data: (6.downto(0)).map { |i| [(today - i).strftime("%b %d"), rand(50..300)] } }
    ]
  end

  def demo_pie_data
    { "Web" => 35, "API" => 25, "CLI" => 20, "Testing" => 12, "DevOps" => 8 }
  end
end
