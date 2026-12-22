# Create project directory
mkdir my_project && cd my_project

# Use at least php 8.2 and create a mysql or mariadb database

# Install TYPO3 via Composer
composer create-project "typo3/cms-base-distribution:^14"
# Recommended: Require the default theme
composer req typo3/theme-camino
# Run TYPO3 CLI setup. It imports the demo site of the theme.
vendor/bin/typo3 setup
