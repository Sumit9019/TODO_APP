class AddPriorityLevelAndDeadlineToTodoItems < ActiveRecord::Migration[6.0]
  def change
    add_column :todo_items, :priority, :string, default: 'Unassigned'
    add_column :todo_items, :level, :string, default: 'Unassigned Priority'
    add_column :todo_items, :deadline, :datetime
  end
end
