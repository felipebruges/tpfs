source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '2.5.1'

gem 'activeadmin', '~> 2.2.0'                        # admin framework
gem 'breadcrumbs_on_rails', '~> 3.0.1'               # breadcrumbs helper
gem 'bootsnap', '>= 1.1.0', require: false           # reduces boot times through caching
gem 'bootstrap', '~> 4.3.1'                          # front end framework
gem 'bootstrap4-datetime-picker-rails', '~> 0.3.1'   # datepicker input
gem 'cocoon', '~> 1.2.14'                            # nested forms
gem 'devise', '~> 4.7.0'                             # user authentication
gem 'devise-bootstrap-views', '~> 1.1.0'             # Bootstrap'd devise views
gem 'font-awesome-sass', '~> 5.9.0'                  # icon library
gem 'icalendar', '~> 2.5.3'                          # generating ICS files
gem 'jquery-rails', '~> 4.3.5'                       # jQuery with Rails
gem 'pg', '~> 1.1.4'                                 # PostgreSQL
gem 'puma', '~> 3.12.1'                              # app server
gem 'rails', '~> 5.2.3'                              # Ruby on Rails !
# gem 'rails-controller-testing'
gem 'sassc-rails', '~> 2.1.2'                        # Sass (C implementation) for CSS
gem 'simple_calendar', '~> 2.0'                      # Calendar views
gem 'uglifier', '>= 1.3.0'                           # compressor for JavaScript assets

group :development, :test do
  gem 'factory_bot_rails', '~> 5.0.2'                # ruby objects for test data
  gem 'faker', '~> 2.1.2'                            # fake test data
  gem 'pry-byebug', '~> 3.7.0'                       # debugging with pry and byebug
  gem 'rspec-rails', '~> 3.8.2'                      # testing framework
  gem 'shoulda-matchers', '~> 4.1.2'                 # common testing functionality
  gem 'simplecov', '~> 0.17.0', require: false       # code coverage analysis
end

group :development do
  gem 'annotate', '~> 2.7.5'                         # annotate models with their attrs
  gem 'brakeman', require: false                     # security analyzer
  gem 'bullet', '~> 6.0.2'                           # warn about N+1 queries
  gem 'fasterer', '~> 0.6.0'                         # code speed analyzer
  gem 'letter_opener', '~> 1.7.0'                    # preview emails browser
  gem 'listen', '>= 3.1.5', '< 3.2'                  # listen to file modifications
  gem 'rubocop', '~> 0.74.0', require: false         # code analyzer
  gem 'spring', '~> 2.1.0'                           # keep dev app running
  gem 'spring-watcher-listen', '~> 2.0.1'            # make spring use listen
  gem 'web-console', '~> 3.7.0'                      # console in browser
end

gem 'tzinfo-data', '~> 1.2.5', platforms: %i[mingw mswin x64_mingw jruby] # Windows zoneinfo
