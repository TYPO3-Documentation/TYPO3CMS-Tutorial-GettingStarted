# Create project directory
mkdir my_project && cd my_project

# Initialize DDEV project
ddev config --php-version 8.5 --webserver-type apache-fpm --docroot public --project-type typo3 --web-environment-add="TYPO3_CONTEXT=Development/DDEV"

# Start DDEV
ddev start

# Install TYPO3 via Composer
ddev composer create-project "typo3/cms-base-distribution:^14"
# Recommended: Require the default theme
ddev composer req typo3/theme-camino
# Run TYPO3 CLI setup (database credentials are pre-filled). It imports the
# demo site of the theme.
ddev typo3 setup --server-type=other

# Open the Backend login in a browser
ddev launch /typo3/
