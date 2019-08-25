source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '2.5.1'

# gem 'activeadmin', '~> 1.0.0.pre5'                   # admin framework
# gem 'bootstrap', '~> 4.1.3'                          # front end framework
# gem 'breadcrumbs_on_rails', '~> 3.0.1'               # breadcrumbs helper
# gem 'devise', '~> 4.6.2'                             # user authentication
# gem 'devise-bootstrap-views', '~> 1.0'               # Bootstrap'd devise views
# gem 'figaro', '~> 1.1.1'                             # app credentials
# gem 'font-awesome-rails', '~> 4.7.0.5'               # icon library
gem 'bootsnap', '>= 1.1.0', require: false           # reduces boot times through caching
gem 'pg', '>= 0.18', '< 2.0'                         # PostgreSQL
gem 'puma', '~> 3.12.1'                              # app server
gem 'rails', '~> 5.2.3'                              # Ruby on Rails !
gem 'sass-rails', '~> 5.1.0'                         # SCSS for stylesheets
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
  gem 'annotate', '~> 2.7.5'                         # annotate models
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
