class TodoItem < ApplicationRecord
    belongs_to :account
  
    # Define priority levels
    PRIORITY_LEVELS = ['low', 'medium', 'high']
  
    # Scope to filter tasks by account
    scope :by_account, ->(account) { where(account_id: account.id) }
  
    # Calculate task level based on priority, created_at, and deadline
    def level
      case priority
      when 'high'
        'High Priority'
      when 'medium'
        deadline && deadline > 2.days.from_now ? 'Medium Priority' : 'Low Priority'
      when 'low'
        'Low Priority'
      else
        'Unassigned Priority'
      end
    end
  
    # Check if the task is overdue based on deadline
    def overdue?
      deadline && deadline < Time.current
    end
  
    
    def self.ransackable_attributes(auth_object = nil)
      ["account_id", "created_at", "deadline", "id", "is_completed", "priority", "title", "updated_at"]
    end
  
    # ✅ Ransack search: allowlist associations
    def self.ransackable_associations(auth_object = nil)
      ["account"]
    end
  end
  