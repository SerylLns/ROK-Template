# frozen_string_literal: true

class SearchBox < Base
  def initialize(action: "/search", compact: false, placeholder: "Search...", value: "", name: "q")
    @action = action
    @compact = compact
    @placeholder = placeholder
    @value = value
    @name = name
  end

  def view_template
    form(
      action: @action,
      method: "get",
      class: "relative",
      data: { controller: "search", turbo_frame: "_top" }
    ) do
      div(class: "relative") do
        render Lucide::Search.new(class: "absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-text-muted pointer-events-none")

        input(
          type: "search",
          name: @name,
          value: @value,
          placeholder: @placeholder,
          autocomplete: "off",
          class: input_classes,
          data: { search_target: "input", action: "input->search#submit" }
        )

        kbd_hint unless @compact
      end
    end
  end

  private

  def kbd_hint
    div(class: "absolute right-3 top-1/2 -translate-y-1/2 hidden sm:flex items-center gap-1") do
      kbd(class: "px-1.5 py-0.5 text-xs font-mono text-text-faint bg-surface-overlay border border-border rounded") { "/" }
    end
  end

  def input_classes
    base = "w-full bg-surface-raised border border-border rounded-lg text-text placeholder:text-text-faint focus:outline-none focus:border-accent focus:ring-1 focus:ring-accent transition-colors"
    if @compact
      "#{base} pl-9 pr-3 py-1.5 text-sm"
    else
      "#{base} pl-10 pr-12 py-3 text-base"
    end
  end
end
