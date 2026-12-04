..  include:: /Includes.rst.txt
..  index:: Backend; Top bar
..  _top-bar:

===========
The top bar
===========

The top bar features a set of menus that allow you to quickly carry out common administrative tasks.

The top bar also contains specific information about your instance of TYPO3
including the name of your site and also the version of TYPO3 it is currently running.

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/TopBar.png
    :zoom: lightbox
    :alt: Top bar of the backend with eight numbered items: the button to
        collapse the module menu (1), the TYPO3 logo with the name of the
        site and the version (2), and the buttons "Search" (3), "Clear
        cache" (4), "System Information" (5), "Bookmarks" (6), "Recently
        opened documents" (7), and the user menu (8)

    The top bar

#.  To the left is the icon for **minimizing the Module Menu**.
#.  Next comes the **TYPO3 CMS logo**
    (which may have been modified by an extension).
    Then comes the **name of your site**. This is part of global
    configuration, which is described later.
#.  The search button opens a general **"Search"** field, which will search
    through records (pages, content elements, users, etc.)  that exist
    within your installation of TYPO3.
#.  The lightning bolt icon opens the **Clear Cache** menu to flush the various
    caches that are used by TYPO3 CMS to improve performance.
    Caches are described in detail in
    :ref:`Caching <t3coreapi:caching>` in TYPO3 Explained.
#.  The next icon opens up a panel showing various information
    about the environment.
#.  The bookmark icon will open a list of **Bookmarks**. You can add one on most pages
    in the backend by clicking the share icon in the DocHeader and selecting "Create
    a bookmark to this record" in the dropdown.
#.  The document icon opens the list of **Recently opened documents**: the
    records that you opened for editing, so that you can go back to them.
    The system extension :composer:`typo3/cms-opendocs` provides it.
#.  Your user name is displayed next. It opens a menu giving access
    to the **"User Settings"** module, where you can change your password
    and configure other backend preferences. You can also "Logout" of
    the CMS from this menu option.
