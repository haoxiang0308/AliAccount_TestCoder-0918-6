# A simple Chef recipe to install a package
apt_package 'curl' do
  action :install
end