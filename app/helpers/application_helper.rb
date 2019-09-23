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
        text: 'Clientes',
        count: Client.count
      ),
      OpenStruct.new(
        path: trainers_url,
        current_controller: controller.controller_name == 'trainers',
        icon: 'user-ninja',
        text: 'Entrenadores',
        count: Trainer.count
      ),
      OpenStruct.new(
        path: training_session_plans_url,
        current_controller: controller.controller_name == 'training_session_plans',
        icon: 'calendar-alt',
        text: 'Planes',
        count: TrainingSessionPlan.count
      ),
    ]
  end
end
