# config/initializers/openai.rb
require 'openai'

OpenAIClient = begin
  api_key = ENV['OPENAI_API_KEY']
  if api_key.blank?
    Rails.logger.warn("[OpenAI] OPENAI_API_KEY is not set; OpenAIClient will not be configured.")
    nil
  else
    OpenAI::Client.new(access_token: api_key)
  end
rescue => e
  Rails.logger.error("[OpenAI] initialization error: #{e.message}")
  nil
end
