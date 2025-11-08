class Call < ApplicationRecord
  validates :phone_number, presence: true
  
  enum :status, {
    pending: 0,
    calling: 1,
    completed: 2,
    failed: 3,
    busy: 4,
    no_answer: 5
  }
  
  scope :successful, -> { where(picked_up: true) }
  scope :failed_calls, -> { where(status: [:failed, :busy, :no_answer]) }
end