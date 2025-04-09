class ApplicationController < ActionController::Base
    # Handle routing errors and show custom 404 page
    def page_not_found
      # Render the custom 404 page
      render file: Rails.root.join('public', '404.html'), status: :not_found
    end
  end