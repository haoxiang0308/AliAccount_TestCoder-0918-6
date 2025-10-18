# Chef Recipe to Install a Package
#
# This recipe installs a package using the package resource

# Install the 'curl' package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Example of conditional installation
package 'unzip' do
  action :install
  not_if { platform?('mac_os_x') }  # Don't install on macOS
end