module CallsHelper
  def status_color(status)
    case status
    when 'completed' then 'bg-green-100 text-green-800'
    when 'calling' then 'bg-blue-100 text-blue-800'
    when 'failed', 'busy', 'no_answer' then 'bg-red-100 text-red-800'
    else 'bg-gray-100 text-gray-800'
    end
  end
end