# app/controllers/articles_controller.rb
require_dependency Rails.root.join("app/services/open_ai_service").to_s


class ArticlesController < ApplicationController
  skip_forgery_protection
  before_action :set_article, only: %i[show]

  def index
    @articles = Article.published.order(created_at: :desc)
    @page_title = "All Articles"
  end

  def show
    # @article is set by set_article
  end

  # inside ArticlesController
  def generate_bulk
    titles_input = params[:titles].to_s
    titles = titles_input.split("\n").map(&:strip).reject(&:blank?)

    if titles.empty?
      redirect_to blog_path, alert: "Please enter at least one article title"
      return
    end

    service = OpenAIService.new
    generated_count = 0
    errors = []

    titles.each do |title|
      Rails.logger.info("[ArticlesController] Generating article for: #{title}")
      begin
        content = service.generate_article(title)
        if content && content[:body].present?
          Article.create!(
            title: title,
            content: content[:body],
            summary: content[:summary],
            topic: content[:topic],
            slug: title.parameterize,
            published: true
          )
          generated_count += 1
        else
          errors << "#{title}: no content returned"
        end
  
        # small pause to avoid hitting rate limits too quickly
        sleep 1
      rescue => e
        Rails.logger.error("[ArticlesController] generate_bulk error for '#{title}': #{e.class} #{e.message}")
        errors << "#{title}: #{e.message}"
      end
    end

    if errors.any?
      redirect_to blog_path, alert: "Generated #{generated_count} articles. Errors: #{errors.join('; ')}"
    else
      redirect_to blog_path, notice: "✅ Successfully generated #{generated_count} articles!"
    end
  end
  
  
  private

  def set_article
    @article = if params[:id] =~ /\A\d+\z/
                 Article.find_by(id: params[:id])
               else
                 Article.find_by(slug: params[:id]) || Article.find_by(id: params[:id])
               end

    unless @article
      render file: Rails.root.join("public/404.html"), status: :not_found, layout: false and return
    end
  end
end
