# lib/tasks/scheduler.rake
desc 'Deactivate TrainingSessionPlans that have expired (called by Heroku scheduler)'
task deactivate_expired_plans: :environment do
  puts
  updated_plans_ids = []
  TrainingSessionPlan.where(active: true).find_each do |plan|
    if plan.expires_on.past? || plan.sessions_expired?
      updated_plans_ids << plan.id
      plan.deactivate!
    end
  end
  puts "Updated Plans' IDs: #{updated_plans_ids}"
  puts
end
