..  include:: /Includes.rst.txt

..  _settings:

========
Settings
========

There are different possibilities to make settings to your installation or
parts of it.

..  contents::

..  _settings-global:

Global settings
===============

Global settings can be made in the modules under the :guilabel:`Admin Tools` section,
which updates the :file:`config/system/settings.php` file. Alternatively, settings can
be overridden manually in the :file:`config/system/additional.php` file. Avoid making
manual changes to the first file mentioned, as it is auto-managed.

..  todo: Also explain Configuration Presets and Feature Toggles here?

..  _settings-global-extension:

Global extension settings
-------------------------

..  versionchanged:: 14.0
    :changelog: feature-107628-1729026000

    This module has been moved from :guilabel:`Admin tools` to
    :guilabel:`System`.

Global settings for installed extensions, including some that are part of a
default installation, can be made in the
:guilabel:`System > Settings > Extension Configuration` submodule.

..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/ExtensionConfiguration.png
    :zoom: gallery
    :alt: Module "System > Settings" (marked) with the button "Configure
        extensions…" (marked) on the card "Extension Configuration"

    You can find the global Extension Configuration in module Settings

After opening the submodule, you can make your changes and hit "Save":


..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/ExtensionConfigurationDetail.png
    :zoom: gallery
    :alt: Dialog "Extension Configuration" with a text in the field "Footnote"
        of the extension "backend" and the button that saves it (marked)

    Make changes and hit "Save".

..  note::
    The :file:`config/system/settings.php` file has to be writable. If you keep
    it under version control, make sure to commit and push your changes.

..  _settings-site:

Site handling
=============

One TYPO3 installation can contain more then one site. Even if you only have one
site in your installation, important settings can be made in the Site Configuration.
Read more about this in the chapter
:ref:`Create a new site configuration <siteconfiguration>`.

Site configurations are stored in a file called
:file:`config/sites/my-site/config.yaml` and can be edited from the
:guilabel:`Sites > Setup` module. Each site must have a unique key, called
the "Site Identifier". For demonstration purposes, we use "my-site" here. The
Site Identifier is also used as the path for saving the configuration file.

..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/SiteIdentifier.png
    :zoom: gallery
    :alt: Form "camino · Site configuration" on the tab "General", with the
        field "Site Identifier" (marked) changed to "my-site"

    The Site Identifier can be changed in this field

Find detailed information in :ref:`TYPO3 Explained, Site handling <t3coreapi:sitehandling>`.

..  _settings-site-settings:

Site settings
-------------

You can edit site settings in the :guilabel:`Sites > Setup > Settings` module.
Changes are written to the :file:`config/sites/my-site/settings.yaml` file. If you
keep this file under version control, you must commit and push the changes made
to this file.

..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/SiteSettingsOverview.png
    :zoom: gallery
    :alt: Module "Sites > Setup" with the site "Camino", its entry point
        "/camino/", and the buttons to edit the site configuration (1) and
        the site settings (2)

    You can find all sites in the "Settings" module. If editable settings are available, there are buttons to edit the site configuration (1) and settings (2)

You can find more information about this editor in
:ref:`TYPO3 Explained, Site settings editor <t3coreapi:site-settings-editor>`.

If site settings are available, refer to the documentation of the extension
offering them.

The following optional Core extensions offer site settings:

*   :composer:`typo3/cms-fluid-styled-content`:
    :ref:`Site set "Fluid Styled Content" <typo3/cms-fluid-styled-content:site-set-fluid-styled-content>`.
    Commonly used in projects that do not depend on :composer:`bk2k/bootstrap-package`.
*   :composer:`typo3/cms-felogin`:
    :ref:`Settings for the "Frontend Login" site set <typo3/cms-felogin:configuration-site-set-settings>`.
    Used to offer a login for frontend users.
*   :composer:`typo3/cms-indexed-search`:
    :ref:`Settings of the site set "Indexed Search" <typo3/cms-indexed-search:site-set-settings>`.
    Used to display a search box and offer basic indexing of a page without the need
    for a Solr core, as would be required by :composer:`apache-solr-for-typo3/solr`.
*   :composer:`typo3/cms-seo`:
    :ref:`Site sets settings of EXT:seo <typo3/cms-seo:configuration-site-set-settings>`.
    Used to improve meta tags and page titles, and provides an XML sitemap.

You can define custom site settings in your site package:
:ref:`TYPO3 Sitepackage Tutorial <t3sitepackage:start>`.

..  todo: link to the site settings page in the sitepackage tutorial once it is written.

For detailed information on this topic, see also
:ref:`TYPO3 Explained, Site settings <t3coreapi:sitehandling-settings>`.

..  _settings-typoscript:

Page wide frontend definitions: TypoScript
==========================================

TypoScript is a configuration language used to configure both the frontend
output and the backend of a TYPO3 web site. TypoScript can be managed in a TypoScript
record, which can be found in the :guilabel:`Sites > TypoScript` module.

..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/TypoScriptModule.png
    :zoom: gallery
    :alt: "TypoScript Overview" of the module "Sites > TypoScript" with the
        pages "Camino", which has the site set "Camino", and "Start page",
        which has the TypoScript record "Start page" (marked)

    Edit the TypoScript record by clicking on the name of the record in the overview module

TypoScript affects the page on which it is defined, and any subpages. In most cases,
TypoScript is only defined on the root page of a site. In this case. the
settings made here affect the entire page.

You can also navigate between the different submodules by using the submodule menu:

..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/TypoScriptModuleMenu.png
    :zoom: gallery
    :alt: Open menu (marked) in the docheader of the TypoScript module, with
        the submodules "TypoScript Overview", "Constant Editor", "Edit
        TypoScript Record", "Active TypoScript", and "Included TypoScript"

    Switch between the different submodules of the TypoScript module.

See also the complete :ref:`TypoScript Reference <t3tsref:start>`.

..  todo: Describe TypoScript in more detail?

..  _settings-page-tsconfig:

Page wide backend settings: Page TSconfig
=========================================

Read more about this topic in :ref:`Setting page TSconfig <t3tsref:setting-page-tsconfig>`.

..  todo: Add screenshots, mention the module etc?
