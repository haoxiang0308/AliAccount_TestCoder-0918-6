# This is a sample Chef recipe to install a package
# The actual package name and installation method may vary depending on the platform

package 'vim' do
  action :install
end