class TwilioController < ApplicationController
  skip_before_action :verify_authenticity_token
  
  def voice
    response = Twilio::TwiML::VoiceResponse.new do |r|
      r.say(
        message: "Hello, this is a test call from the autodialer system. This call is for testing purposes only. Thank you.",
        voice: 'Polly.Aditi',
        language: 'en-IN'
      )
      r.pause(length: 1)
      r.say(
        message: "Goodbye.",
        voice: 'Polly.Aditi',
        language: 'en-IN'
      )
    end
    
    render xml: response.to_s
  end
  
  def status
    call_sid = params['CallSid']
    call_status = params['CallStatus']
    call_duration = params['CallDuration']
    
    call = Call.find_by(twilio_sid: call_sid)
    if call
      call.update(
        status: map_twilio_status(call_status),
        duration: call_duration,
        picked_up: ['completed', 'in-progress'].include?(call_status)
      )
    end
    
    head :ok
  end
  
  private
  
  def map_twilio_status(status)
    case status
    when 'completed' then :completed
    when 'busy' then :busy
    when 'no-answer', 'canceled' then :no_answer
    when 'failed' then :failed
    else :calling
    end
  end
end