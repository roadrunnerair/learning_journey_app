json.extract! learning_record, :id, :title, :content, :learning_time, :created_at, :updated_at
json.url learning_record_url(learning_record, format: :json)
