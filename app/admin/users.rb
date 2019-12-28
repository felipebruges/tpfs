ActiveAdmin.register User do
  menu priority: 1
  permit_params :email, :first_names, :last_names, :document_id, :phone, :password,
                :password_confirmation

  filter :email
  filter :role, as: :select, collection: proc { User::ROLES_FOR_SELECT }
  filter :first_names
  filter :last_names
  filter :document_id
  filter :phone
  filter :assessments
  filter :created_at
  filter :updated_at

  controller do
    def update_resource(resource, params)
      if params.first[:password].blank? && params.first[:password_confirmation].blank?
        params.first.delete('password')
        params.first.delete('password_confirmation')
      end
      super
    end
  end

  index do
    selectable_column
    column :id
    column :email do |user| link_to(user.email, admin_user_path(user)); end
    column :role do |user| status_tag(user.role); end
    column :first_names
    column :last_names
    column :document_id
    column :phone
    column :assessments do |user| status_tag(user.assessments.size); end
    column :created_at
    actions
  end

  show do |user|
    attributes_table do
      row :id
      row :email
      row :role do status_tag(user.role); end
      row :first_names
      row :last_names
      row :document_id
      row :phone
      row :created_at
      row :updated_at
    end
    # attributes_table do
    #   row :assessments
    # end
  end

  form do |f|
    if f.object.new_record?
      f.inputs 'Attributes' do
        f.input :first_names
        f.input :last_names
        f.input :email
        f.input :document_id
        f.input :phone
        f.input :password
        f.input :password_confirmation
      end
    else
      f.inputs 'Attributes' do
        f.input :first_names
        f.input :last_names
        f.input :email
        f.input :document_id
        f.input :phone
      end
      f.inputs 'Change password' do
        f.input :password
        f.input :password_confirmation
      end
    end
    f.actions
  end
end
