#!/bin/bash
# setup-canvas.sh - Initial setup script for Canvas LMS on AWS

echo "Installing Canvas LMS dependencies..."
bundle install
yarn install --frozen-lockfile

echo "Configuring database..."
cp config/database.yml.example config/database.yml
# In a real scenario, we would use sed to inject RDS host, user, pwd

echo "Precompiling assets..."
RAILS_ENV=production bundle exec rake canvas:compile_assets

echo "Running initial migrations..."
RAILS_ENV=production bundle exec rake db:migrate

echo "Canvas LMS setup complete!"
