ActiveAdmin.register AdminUser do
  menu priority: 100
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
    column :email do |admin_user|
      link_to admin_user.email, admin_admin_user_path(admin_user)
    end
    column :current_sign_in_at
    column :sign_in_count
    column :created_at
    actions
  end

  form do |f|
    if f.object.new_record?
      f.inputs 'Attributes' do
        f.input :email
        f.input :password
        f.input :password_confirmation
      end
    else
      f.inputs 'Attributes' do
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
