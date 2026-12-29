..  include:: /Includes.rst.txt
..  index:: Backend; Page tree
..  _page-tree:

=========
Page tree
=========

The page tree represents the hierarchical structure of your site and its pages. In
most cases this corresponds exactly to the navigation structure
of your website. The page tree can be expanded by clicking
the arrow to the left of each page.

..  rst-class:: bignums


1.  :ref:`Enter the backend <backend-login>` and select the :guilabel:`Content > Layout` module

    Click on :guilabel:`Content > Layout` now.

2.  Look at the page tree in the backend:

    For example, click on the arrow next to the page called "Camino",
    and then "Footer navigation".

    Your page tree should look like this:

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/PageTree.png
        :class: with-shadow
        :alt: Page tree with the root page "Camino" expanded, which holds the
            pages "Camino Route Comparison", "Packing List", and "FAQs", and
            the folder "Footer navigation" with the pages "Imprint" and
            "Privacy"

        The page tree with the pages "Camino" and "Footer navigation"
        expanded


3.  View page in the frontend:

    To view the page in the frontend, click on the :guilabel:`View webpage`
    icon in the Docheader.

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PreviewButton.png
        :class: with-shadow
        :alt: Module "Content > Layout" of the page "Camino", with the button
            "View webpage" (marked) in the docheader

        View current page in the frontend

4.  Now take a look at the navigation in the frontend.

    Click on :guilabel:`Packing List` in the main menu on top:

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/Frontend.png
        :alt: Header of the website "Camino" with the main menu "Camino Route
            Comparison", "Packing List", and "FAQs", where "Packing List" is
            the current page
        :class: with-shadow

The main menu on top of your website corresponds to the pages on the first
level below the root page "Camino" in the page tree. The pages in the folder
"Footer navigation" are not part of the main menu.

..  _working-with-the-page-tree:

..  index:: Root page

Working with the page tree
==========================

We will now look at some components of the page tree a little more closely:


Root page
    The page with the globe icon represents the root of your website.
    Multiple websites can exist within a single installation of TYPO3.
    The top node with the TYPO3 logo is a special container which is used
    to store shared resources such as file mounts and backend user records.

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/RootPage.png
    :class: with-shadow
    :alt: Page tree with the root page "Camino" (marked), which has a globe
        icon, below the top node "Getting Started" with the TYPO3 logo

    The root page "Camino" of the demo site


Modules:
    Some modules make use of the page tree, but not all. The presence of the page tree
    implies that the module depends upon the selection of a specific page in the page tree.

Content area:
    Clicking on a page's title opens that page in the content area to
    the right. Hovering over the icon of a page will display its internal id.

Context menu:
    A click on the page icon will open the context menu. **Or**, you
    can right click on the whole page title.

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/ContextMenu.png
        :class: with-shadow
        :alt: Context menu of the page "Packing List" in the page tree, with
            the entries "Show", "Edit", "New subpage", "Info", "Show QR code",
            "Copy", "Cut", "More options...", "Disable", "Delete",
            "History/Undo", and "Clear cache for this page"

        The context menu of a page in the page tree


..  index:: Page tree; Context menu
..  _the-context-menu:

The context menu
================

The context menu of a page is used to access the most common
page related functions. Here is what these options do:

-   **Show**: Opens the page you clicked in the browser (frontend)

-   **Edit**: Lets you edit the page properties

-   **New subpage**: Creates a new page as a subpage of the current page:

    ..  code-block:: none

        parent
         |
         --> current page
              |
              ---> new page

    To create a page in another place, you can also
    :ref:`create new pages with drag and drop <new-page-drag-and-drop>`.

-   **Info**: Displays information about the page

-   **Show QR code**: Shows a QR code with the address of the page in the
    frontend, to open it on a phone

-   **Copy**: Copies the page

-   **Cut**: Cuts the page

-   **More options**:

    -   **More options ... > Sort sub pages**: Changes the order of the
        subpages of the page

    -   **More options ... > Create multiple pages**: Creates several pages at
        once

    -   **More options ... > Mount as treeroot**: Shows only this page and its
        subpages in the page tree

    -   **More options ... > Show in menu** or **Hide in menu**: Shows or hides
        the page in the menus of the website

    -   **More options ... > Export**: Opens the export tool and preselects the selected page

    -   **More options ... > Import**: Opens the import tool and preselects the selected
        page

-   **Enable** or **Disable**: Enables or disables the page depending on its current state.
    Disabled pages can be edited as normal, but are not accessible from the frontend.

-   **Delete**: Deletes the page

-   **History/Undo**: Shows the change history of the page (who did which
    changes when)

-   **Clear cache for this page**: Removes the page from the cache, so the
    frontend shows your changes


..  index:: Pages; Create
..  _new-page-drag-and-drop:

Create new pages with drag and drop
===================================

You can also create new pages using drag and drop.

..  rst-class:: bignums

1.  Clicking on the "Create new pages" icon (top left of the page tree)

2.  Drag and drop a "Standard" page to its desired location in the page tree.


    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/NewPageIcon.png
        :alt: The mouse pointer on the icon "Standard Page" (marked) in the row
            of icons above the page tree
        :class: with-shadow

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/DragNewPage.png
        :alt: The label "Create new Standard Page" at the mouse pointer, and a
            line below the page "Packing List" that shows the new position
        :class: with-shadow

3.  A new page has now been created at the desired location.

    By default it will be called "[Default Title]" which can be changed
    right away by entering a new title.

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/NewPageTitle.png
        :alt: Dialog "Create new page" with the empty, required field "Page
            title"
        :class: with-shadow


..  index:: Modules; View
..  _the-view-module:

The view module
===============

It is also possible to view a page without having to leave the backend. By
selecting the :guilabel:`Content > Preview` module, backend users are able to
preview individual pages and test them against various screen sizes, by
accessing the drop-down menu at the top.

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/PreviewModule.png
    :alt: Module "Content > Preview" with the page "Camino" in a frame of
        320 by 480 pixels, and the drop-down menu "Custom" to choose another
        screen size above it
    :class: with-shadow


..  index:: Page tree; Collapse
..  _collapse-page-tree:

Collapsing the page tree
========================

The page tree can be collapsed to gain screen space, by clicking on the icon
to the right of the search field of the page tree.

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PageTree/CollapsePageTree.png
    :class: with-shadow
    :alt: Page tree with the button "Hide navigation" (marked) to the right of
        its search field

    Collapse or expand the page tree


..  index:: Pages; Edit
..  _editing-pages:

Editing pages
=============

Modifying an existing page or adding a new one is covered in the
:ref:`Editors Tutorial <t3editors:pages>`.

Next we will look at how content is placed on pages.
