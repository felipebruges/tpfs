ActiveAdmin.register User do
  menu priority: 1
  permit_params :email, :first_names, :last_names, :password, :password_confirmation

  filter :email
  filter :current_sign_in_at
  filter :sign_in_count
  filter :created_at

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
    column :first_names
    column :last_names
    column :email do |user| link_to(user.email, admin_user_path(user)); end
    column :created_at
    actions
  end

  form do |f|
    if f.object.new_record?
      f.inputs 'Attributes' do
        f.input :first_names
        f.input :last_names
        f.input :email
        f.input :password
        f.input :password_confirmation
      end
    else
      f.inputs 'Attributes' do
        f.input :first_names
        f.input :last_names
        f.input :email
      end
      f.inputs 'Change password' do
        f.input :password
        f.input :password_confirmation
      end
    end
    f.actions
  end
end
