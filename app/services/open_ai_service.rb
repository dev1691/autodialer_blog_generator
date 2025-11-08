class OpenAiService
  def initialize
    require 'openai'
    @client = OpenAI::Client.new(access_token: ENV['OPENAI_API_KEY'])
  end

  def parse_command(command)
    response = @client.chat(parameters: {
      model: "gpt-3.5-turbo",
      messages: [{ role: "user", content: "Parse command: #{command}" }]
    })
    
    content = response.dig("choices", 0, "message", "content")
    JSON.parse(content, symbolize_names: true)
  rescue
    { action: 'error', phone_numbers: [], message: "Parse failed" }
  end

  def generate_article(title)
    Rails.logger.info "[OpenAI] Generating: #{title}"
    
    response = @client.chat(parameters: {
      model: "gpt-3.5-turbo",
      messages: [{
        role: "user",
        content: "Write a programming article about '#{title}'. Return JSON: {\"topic\":\"...\",\"summary\":\"...\",\"body\":\"...\"}"
      }],
      max_tokens: 1500
    })

    content = response.dig("choices", 0, "message", "content")
    Rails.logger.info "[OpenAI] Response: #{content[0..100] if content}"
    
    return nil unless content
    
    json_text = content.match(/\{.*\}/m)&.to_s
    parsed = JSON.parse(json_text, symbolize_names: true) if json_text
    
    Rails.logger.info "[OpenAI] Parsed: #{parsed.inspect}"
    parsed
  rescue => e
    Rails.logger.error "[OpenAI] Error: #{e.message}"
    Rails.logger.error e.backtrace.first(3).join("\n")
    nil
  end
end

OpenAIService = OpenAiService