# A simple Chef recipe to install a package

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing different packages based on platform
case node['platform_family']
when 'debian'
  package 'wget' do
    action :install
  end
when 'rhel', 'fedora'
  package 'wget' do
    action :install
  end
end