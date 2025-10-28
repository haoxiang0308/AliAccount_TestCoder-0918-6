#
# Cookbook Name:: sample_cookbook
# Recipe:: default
#
# Copyright (c) 2025 The Authors, All Rights Reserved.

# Install a sample package (using curl as an example)
package 'curl' do
  action :install
end

# You can replace 'curl' with any package name you want to install
# Examples: 'git', 'vim', 'nginx', 'apache2', etc.