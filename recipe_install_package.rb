# Recipe to install a package
# This recipe installs a package using the package resource

package 'curl' do
  action :install
end

# Example with multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end