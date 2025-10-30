import configparser
import random
import string

# Create a configparser object
config = configparser.ConfigParser()

# Add sections and key-value pairs for application settings
config['DEFAULT'] = {
    'AppName': 'MyApplication',
    'Version': '1.0.0',
    'Debug': 'False'
}

config['DATABASE'] = {
    'Host': 'localhost',
    'Port': '5432',
    'Name': 'myapp_db',
    'User': 'admin'
}

config['API'] = {
    'BaseUrl': 'https://api.example.com',
    'Timeout': '30',
    'Retries': '3'
}

# Generate a random filename
random_filename = 'config_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.ini'

# Write the configuration to the randomly named file
with open(random_filename, 'w') as configfile:
    config.write(configfile)

print(f'Configuration saved to {random_filename}')