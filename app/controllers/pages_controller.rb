# frozen_string_literal: true

class PagesController < ApplicationController
  layout -> { ApplicationLayout.new(title: "Home", brand: "App") }

  def home
    render Pages::Home.new
  end
end
