module ApplicationHelper
  def bootstrap_class_for(flash_type)
    case flash_type
    when /success/
      'alert-success'
    when /error/
      'alert-danger'
    when /alert/
      'alert-warning'
    when /notice/
      'alert-info'
    else
      flash_type.to_s
    end
  end

  def header_items
    [
      OpenStruct.new(
        path: clients_url,
        current_controller: controller.controller_name == 'clients',
        icon: 'user',
        text: 'Clientes'
      ),
      OpenStruct.new(
        path: trainers_url,
        current_controller: controller.controller_name == 'trainers',
        icon: 'user-ninja',
        text: 'Entrenadores'
      ),
      OpenStruct.new(
        path: training_session_plans_url,
        current_controller: controller.controller_name == 'training_session_plans',
        icon: 'calendar-alt',
        text: 'Planes'
      ),
      OpenStruct.new(
        path: assessments_url,
        current_controller: controller.controller_name == 'assessments',
        icon: 'file-alt',
        text: 'Valoraciones'
      )
    ]
  end

  def localized_resource_name
    I18n.t "activerecord.attributes.#{controller.controller_name.singularize}.resource"
  end

  def build_resource_action
    resource_name = controller.controller_name.singularize
    resource_translation = localized_resource_name.upcase
    path = controller.action_name == 'index' ?
      "new_#{resource_name}_path" : "edit_#{resource_name}_path"
    text = controller.action_name == 'index' ?
      "NUEV#{resource_name == 'assessment' ? 'A' : 'O'} #{resource_translation}" :
      "EDITAR #{resource_translation}"
    OpenStruct.new(
      path: eval(path),
      button_class: 'btn btn-outline-primary btn-sm btn-resource-action',
      icon_type: resource_name == 'assessment' ? 'far' : 'fas',
      icon_name: resource_action_icon,
      text: text
    )
  end

  def build_resource_submit(resource_instance)
    resource_name = controller.controller_name.singularize
    path = controller.action_name == 'edit' ?  "#{resource_name}_path(resource_instance)" : ''
    OpenStruct.new(
      path: eval(path),
      resource_handle: resource_instance_handle(resource_instance),
      save_icon: resource_submit_save_icon,
      create_icon: resource_submit_create_icon,
      delete_icon: resource_submit_delete_icon
    )
  end

  def edit_resource_link(icon_type='fas', icon_name, edit_url)
    link_to(
      icon(icon_type, icon_name),
      edit_url,
      title: 'Editar',
      data: { toggle: 'tooltip', placement: 'top' }
    )
  end

  def attendance_item_to_show(attendance)
    positive_attendance = OpenStruct.new(
      icon_type: 'fas',
      icon_name: 'calendar-check',
      text: 'SÍ ASISTIÓ',
      text_color_class: 'text-success'
    )
    negative_attendance = OpenStruct.new(
      icon_type: 'fas',
      icon_name: 'calendar-times',
      text: 'NO ASISTIÓ',
      text_color_class: 'text-danger'
    )
    unknown_attendance = OpenStruct.new(
      icon_type: 'fas',
      icon_name: 'calendar',
      text: 'POR DEFINIR',
      text_color_class: 'text-secondary'
    )
    item = attendance ? positive_attendance : negative_attendance
    item = unknown_attendance if attendance.nil?
    item
  end

  def current_user_can_update_trainer?(trainer)
    return false if current_user.trainer? && current_user.id != trainer.id
    return true
  end

  def get_page_title
     I18n.t "activerecord.attributes.#{controller.controller_name.singularize}.resource_plural"
  end

  private

  def resource_action_icon
    case controller.controller_name
    when 'clients', 'trainers'
      controller.action_name == 'index' ? 'user-plus' : 'user-edit'
    when 'training_session_plans'
      controller.action_name == 'index' ? 'calendar-plus' : 'edit'
    when 'assessments'
      controller.action_name == 'index' ? 'file' : 'file-signature'
    end
  end

  def resource_instance_handle(resource)
    case controller.controller_name
    when 'clients', 'trainers'
      eval("#{resource}.full_name")
    when 'training_session_plans'
      eval("#{resource}.reference")
    when 'assessments'
      eval("#{resource}.title")
    end
  end

  def resource_submit_save_icon
    case controller.controller_name
    when 'clients', 'trainers'
      'user-check'
    when 'training_session_plans'
      'calendar-check'
    when 'assessments'
      'file-export'
    end
  end

  def resource_submit_create_icon
    case controller.controller_name
    when 'clients', 'trainers'
      'user-plus'
    when 'training_session_plans'
      'calendar-plus'
    when 'assessments'
      'file-medical'
    end
  end

  def resource_submit_delete_icon
    case controller.controller_name
    when 'clients', 'trainers'
      'user-slash'
    when 'training_session_plans'
      'calendar-times'
    when 'assessments'
      'file-times'
    end
  end
end
