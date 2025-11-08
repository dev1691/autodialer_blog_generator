require 'twilio-ruby'

class TwilioService
  def initialize
    @client = Twilio::REST::Client.new(
      ENV['TWILIO_ACCOUNT_SID'],
      ENV['TWILIO_AUTH_TOKEN']
    )
  end
  
  def make_call(call_record)
    begin
      call_record.update(status: :calling)
      
      call = @client.calls.create(
        from: ENV['TWILIO_PHONE_NUMBER'],
        to: call_record.phone_number,
        url: "http://demo.twilio.com/docs/voice.xml"
      )
      
      call_record.update(twilio_sid: call.sid, status: :completed)
      
      { success: true, sid: call.sid }
    rescue Twilio::REST::RestError => e
      call_record.update(status: :failed)
      { success: false, error: e.message }
    end
  end
end