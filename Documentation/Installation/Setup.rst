:navigation-title: Setup

..  include:: /Includes.rst.txt
..  _typo3-setup:

=================================
TYPO3 setup on first installation
=================================

You can set up TYPO3 either via a console command or by using the web-based
Install Tool.

..  contents::
    :local:

..  _typo3-setup-console:

Set up TYPO3 using the console
===============================

To perform an interactive guided setup, run:

..  code-block:: bash

    # Run TYPO3 CLI setup (database credentials are pre-filled)
    ddev typo3 setup --server-type=other --driver=mysqli --host=db --port=3306 --dbname=db --username=db --password=db

The setup asks for the administrator and the name of the project:

..  code-block:: text

    Admin username (user will be "system maintainer") ? j.doe
    Admin user and installer password ?
    Admin user email ? j.doe@example.org
    Give your project a name [default: New TYPO3 Project] ? My Project
    ✓ Congratulations - TYPO3 Setup is done.

If you required the
`default theme <https://docs.typo3.org/permalink/t3start:installation-typo3-default-theme>`_,
the setup imports its demo site, including the site configuration. Without
the theme, the setup asks for the URL of a basic site instead:

..  code-block:: text

    Create a basic site? Please enter a URL [default: no] https://my-project.ddev.site

..  _install-access-typo3-via-a-web-browser:

Set up TYPO3 using the web installer (1-2-3 install tool)
=========================================================

Alternatively, you can use the web-based Install Tool to set up TYPO3.

1.  Create a file named :file:`FIRST_INSTALL` in your webroot:

    ..  code-block:: bash

        ddev exec touch public/FIRST_INSTALL

2.  Open the TYPO3 installer in your browser:

    ..  code-block:: bash

        ddev launch /typo3/install

3.  After completing the setup, access the TYPO3 backend:

    ..  code-block:: bash

        ddev launch /typo3

Log in using the credentials you just created during the setup process.

..  _typo3-setup-application-context:

Set the application context for local development
==================================================

The `ddev config` command of the installation has already set the
application context `Development/DDEV`, which shows detailed error messages
and enables debugging features.

Without it, TYPO3 runs in the application context `Production`. If you
created the DDEV project without the option `--web-environment-add`, set the
context and restart DDEV:

..  code-block:: bash

    ddev config --web-environment-add="TYPO3_CONTEXT=Development/DDEV"
    ddev restart

See also `Application context <https://docs.typo3.org/permalink/t3start:application-context>`_.

..  _typo3-setup-next:

Next steps: Create a basic website
===================================

If you installed the `Default theme <https://docs.typo3.org/permalink/t3start:installation-typo3-default-theme>`_,
the setup has created the demo site of the theme. Open the frontend and have
a look at the website in a browser of your choice:

..  code-block:: bash

    ddev launch

You should see a website like the following:

..  figure:: /Images/GeneratedScreenshots/Installation/NewSite.png
    :alt: Root page "Camino" of the demo site in the frontend, with the main
        menu "Camino Route Comparison", "Packing List", and "FAQs", and the
        headline "Walk the Camino de Compostela"
    :zoom: lightbox

    Frontend of the demo site of the default theme "Camino"

Access the TYPO3 backend:

..  code-block:: bash

    ddev launch /typo3

Log in using the credentials you just created during the setup process. Navigate
to the :guilabel:`Content > Layout` module. You should see something like the
following:

..  figure:: /Images/GeneratedScreenshots/Installation/NewSiteBackend.png
    :alt: Module "Content > Layout" with the page "Camino" of the demo site,
        and its content areas "Hero area" and "Content area" with their
        content elements
    :zoom: lightbox

    Backend of the same website, viewed in the :guilabel:`Content > Layout` module

You can customize the example theme using the
`Site settings <https://docs.typo3.org/permalink/t3start:settings-site-settings>`_
or create new `Sub pages <https://docs.typo3.org/permalink/t3editors:pages-creating>`_
and `Creating content <https://docs.typo3.org/permalink/t3editors:content-creating>`_.

..  rubric:: Trouble shooting:

If there is an error message instead, try clearing the cache:

..  code-block:: bash

    ddev typo3 cache:flush -v

If you can still see no default website, log into the backend and continue to
`create a root page manually <https://docs.typo3.org/permalink/t3start:create-root-page>`_
if none was created automatically.
