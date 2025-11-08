class CallWorker
  include Sidekiq::Worker
  
  def perform(call_id)
    call = Call.find(call_id)
    TwilioService.new.make_call(call)
    sleep 2
  end
end