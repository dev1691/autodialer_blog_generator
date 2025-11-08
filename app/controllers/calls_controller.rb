class CallsController < ApplicationController
  skip_forgery_protection
  
  def index
    @calls = Call.order(created_at: :desc).limit(50)
    @stats = {
      total: Call.count,
      completed: Call.completed.count,
      picked_up: Call.successful.count,
      failed: Call.failed_calls.count,
      pending: Call.pending.count
    }
  end
  
  # ... rest of your methods stay the same
  
  def bulk_upload
    phone_numbers = params[:phone_numbers].to_s.split(/[\n,]/).map(&:strip).reject(&:blank?)
    
    created = 0
    phone_numbers.each do |number|
      normalized = normalize_phone(number)
      if Call.create(phone_number: normalized, status: :pending)
        created += 1
      end
    end
    
    redirect_to calls_path, notice: "#{created} numbers added to queue"
  end
  
  def ai_command
    command = params[:command]
    response = process_ai_command(command)
    
    redirect_to calls_path, notice: response
  end
  
  def start_campaign
    pending_calls = Call.pending.limit(100)
    
    pending_calls.each do |call|
      CallWorker.perform_async(call.id)
    end
    
    redirect_to calls_path, notice: "Started calling #{pending_calls.count} numbers"
  end
  
  def make_call
    @call = Call.find(params[:id])
    result = TwilioService.new.make_call(@call)
    
    if result[:success]
      redirect_to calls_path, notice: "Call initiated to #{@call.phone_number}"
    else
      redirect_to calls_path, alert: "Failed: #{result[:error]}"
    end
  end
  
  private
  
  def normalize_phone(number)
    cleaned = number.gsub(/\D/, '')
    
    if cleaned.length == 10
      "+91#{cleaned}"
    elsif cleaned.start_with?('91') && cleaned.length == 12
      "+#{cleaned}"
    else
      "+#{cleaned}"
    end
  end
  
  def process_ai_command(command)
    # Simple pattern matching for demo - replace with actual Anthropic API call
    if command =~ /call.*?(\+?\d[\d\s\-]+)/i
      number = $1
      call = Call.create(phone_number: normalize_phone(number), status: :pending)
      TwilioService.new.make_call(call)
      return "Calling #{number}"
    elsif command =~ /add.*?(\d[\d\s\-,]+)/i
      numbers = $1.split(/[,\s]+/)
      numbers.each { |n| Call.create(phone_number: normalize_phone(n), status: :pending) }
      return "Added #{numbers.count} numbers"
    end
    
    "Command processed"
  rescue => e
    "Error: #{e.message}"
  end
end