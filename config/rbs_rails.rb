RbsRails.configure do |config|
  # gem_rbs_collection declares the Active Storage and Action Text models. The associations rbs_rails generates for them
  # duplicate those declarations, and Steep then stops type checking the classes altogether.
  config.ignore_model_if do |klass|
    klass.name.start_with?("ActiveStorage::", "ActionText::")
  end
end
