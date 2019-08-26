ActiveAdmin.register User do
  menu priority: 1
  permit_params :email, :password, :password_confirmation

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
    column :email do |user| link_to(user.email, admin_user_path(user)); end
    column :current_sign_in_at
    column :sign_in_count
    column :created_at
    actions
  end

  form do |f|
    f.inputs 'Attributes' do
      f.input :email
    end
    f.inputs 'Change password' do
      f.input :password
      f.input :password_confirmation
    end
    f.actions
  end
end
