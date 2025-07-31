ActiveAdmin.register Category do
  permit_params :name

  # ✅ Explicitly define filters
  filter :name
  filter :created_at
  filter :updated_at

  index do
    selectable_column
    id_column
    column :name
    column :created_at
    actions
  end
end
