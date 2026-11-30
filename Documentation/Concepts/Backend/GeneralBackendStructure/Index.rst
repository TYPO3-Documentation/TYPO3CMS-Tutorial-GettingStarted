:navigation-title: Structure
..  include:: /Includes.rst.txt
..  _general-backend-structure:

=========================
General backend structure
=========================

Here is a complete overview of the backend interface and its structure.

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/BackendAreasOverview.png
    :alt: Module "Content > Layout" of the page "Camino" with five framed
        and numbered areas: the top bar (1), the module menu (2), the page
        tree (3), the docheader (4), and the content area (5)

    Overview of the whole TYPO3 CMS backend

Situated in the center left of page is the
*page tree* and to its right the (main) *content area*.

:ref:`Top bar <top-bar>` (1)
    This gives you access to your user settings, logout, search
    etc.

Module menu (2)
    This is the main menu of the TYPO3 CMS backend. It is divided
    into main modules (:guilabel:`Content`, :guilabel:`Media`, etc.) and
    their sub-modules.

:ref:`Page tree <page-tree>` (3)
    This can be used to browse through and select pages.

Docheader (4) and Content area (5)
    The content in these areas depends on which backend module is currently
    opened.

..  toctree:: The backend structure in depth
    :maxdepth: 1
    :titlesonly:

    TopBar/Index
    PageTree/Index
    ContextMenu/Index
