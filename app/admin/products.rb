ActiveAdmin.register Product do
  permit_params :name, :description, :price, :category_id, :image



  filter :name
  filter :price
  filter :category
  filter :created_at

  form do |f|
    f.inputs do
      f.input :name
      f.input :description
      f.input :price
      f.input :category
      f.input :image, as: :file
    end
    f.actions
  end

  show do
    attributes_table do
      row :name
      row :description
      row :price
      row :category
      row :image do |product|
        if product.image.attached?
          image_tag url_for(product.image), width: "150"
        else
          "No image uploaded"
        end
      end
    end
  end

  index do
    selectable_column
    id_column
    column :name
    column :category
    column :price
    column :image do |product|
      if product.image.attached?
        image_tag url_for(product.image), width: "50"
      else
        "None"
      end
    end
    actions
  end
end

