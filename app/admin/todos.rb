ActiveAdmin.register TodoItem do
    # Set the menu label and priority
    menu label: "All Todos", priority: 2
  
    # Scope: Show all todos by default
    scope :all, default: true
  
    # Filters
    filter :title
    filter :account_email, as: :string, label: 'User Email'
    filter :priority
    filter :level
    filter :deadline
    filter :is_completed
    filter :created_at
  
    # Index page
    index do
      selectable_column
      id_column
      column :title
      column("User") { |todo| todo.account&.email }
      column :priority
      column :level
      column :deadline
      column :is_completed
      column :created_at
      actions
    end
  
    # Show page for a single todo
    show do
      attributes_table do
        row :id
        row :title
        row("User") { |todo| todo.account&.email }
        row :priority
        row :level
        row :deadline
        row :is_completed
        row :created_at
        row :updated_at
      end
    end
  
    # Form for editing (if needed)
    form do |f|
      f.inputs do
        f.input :title
        f.input :account, as: :select, collection: Account.all.map { |a| [a.email, a.id] }
        f.input :priority, as: :select, collection: ['Low', 'Medium', 'High']
        f.input :level
        f.input :deadline, as: :datetime_picker
        f.input :is_completed
      end
      f.actions
    end
  
    permit_params :title, :priority, :level, :deadline, :is_completed, :account_id
  end
  