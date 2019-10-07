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

  def app_header_items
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
    ]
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
end
