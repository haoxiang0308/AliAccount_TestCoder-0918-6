# Recipe to install a package using Chef
#
# This recipe installs the curl package

package 'curl' do
  action :install
end

# Optional: Print a message after installation
log 'Package installation completed' do
  message 'The curl package has been installed successfully'
  level :info
end