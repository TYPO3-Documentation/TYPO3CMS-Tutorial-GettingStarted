:navigation-title: Layout module

..  include:: /Includes.rst.txt
..  _page-content:
..  _layout-module:

================================
"Layout" backend module in TYPO3
================================

..  versionchanged:: 14.0
    :changelog: feature-107628-1729026000

    The main module `Web` has been renamed to `Content`, the module itself has
    been renamed from `Page` to `Layout`.

The :guilabel:`Content > Layout` module is used by the editors of the site to add
and modify content elements on the page.

The Editors Guide, chapter :ref:`Content Elements <t3editors:content-elements>`,
covers practical topics on how to work with content.

..  contents:: Topics related to the :guilabel:`Content > Layout` module

..  _page-layout:

Page layout / backend layout
============================

Within the :guilabel:`Content > Layout` module there can be one or more areas
(also called columns)
in which content can be added. The columns to be displayed in the backend
are defined via page TSconfig in a so-called backend layout, sometimes also
called page layout. The site package tutorial describes how page layouts
can be configured and used: :ref:`Page layouts with page
TSconfig <t3sitepackage:content-mapping-backend-layout>`.

The topic is also covered in-depth in the TSconfig Reference,
chapter :ref:`Backend layouts <t3tsref:backend-layouts>`.

..  _page-new-content:

The "New Page Content" wizard
=============================

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/NewPageContentWizard.png
    :zoom: lightbox
    :alt: Dialog "New Page Content" with a search field, the groups "Typical
        page content", "Teaser", and "Form elements", and the content
        elements "Regular Text Element", "Text & Images", "Author card",
        and "Testimonial"

    The "New page content" wizard

When an editor adds a new content element to the page the "New Page Content"
wizard is displayed. Available :ref:`content elements <page-content-elements>` and
:ref:`plugins <page-plugins>` are ordered into groups.

You can use the page TSconfig setting
:ref:`mod.wizard.newContentElement.wizardItems <t3tsref:pagenewcontentelementwizard>`
to hide or edit content elements displayed here. For example you can hide the
"HTML" content element supplied by :composer:`typo3/cms-fluid-styled-content`:

..  code-block:: typoscript
    :caption: EXT:my_sitepackage/Configuration/page.tsconfig

    mod.wizards.newContentElement.wizardItems {
        special.removeItems := addToList(html)
    }

..  _page-content-elements:

Content elements
================

You can use the community extension :composer:`friendsoftypo3/content-blocks` to
define additional content elements. Many third party extensions like
:composer:`bk2k/bootstrap-package` offer pre-defined content elements or, like
:composer:`georgringer/news` :ref:`plugins <page-plugins>`.

New content elements can also be created without relying on third party
extensions. You need basic knowledge on :ref:`TCA <tca>`,
:ref:`TypoScript <typoscript>`, and
:ref:`templating with Fluid <fluid-templates>`. You have to use PHP for some
basic configurations but need no in-depth knowledge of programming.

See :ref:`create a custom content element type <t3coreapi:adding-your-own-content-elements>`.

..  _page-plugins:

Plugins
=======

A plugin is a special kind of content element. It typically provides dynamic or
interactive functionality. Many third party extensions offer ready to use
plugins for a wide range of functionality. For example plugins to display news:
:composer:`georgringer/news`, plugins to perform searches:
:composer:`apache-solr-for-typo3/solr`, to display Open Street maps:
:composer:`wsr/myleaflet`, event management with registration:
:composer:`derhansen/sf-event-mgt-contentelements` and many more.

The chapter :ref:`How to find extensions <how-to-find-extensions>` covers
searching for suitable extensions.

Usually a PHP class called a "controller" manages
the functionality and display of the plugin. To create a custom plugin you
need some experience in PHP programming and dealing with databases etc.

..  note::
    In TYPO3 a plugin is a special type of content element that can be added to
    a page to provide complex functionality.

    Other content management systems like wordpress use the word "plugin" to
    describe what we call an :ref:`extension <concepts-extensions>` in TYPO3.

..  _preview-page:

How to preview a page
=====================

The preview function in TYPO3 allows you to check pages before publishing them.

#.  Preview from the :guilabel:`Content > Layout` module

    *   You can preview a page by clicking the page icon of the desired page in
        the page tree. Click the ´show´ icon in the appearing context menu.
        The page will open in a new tab.

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PreviewMenu.png
        :zoom: lightbox
        :alt: Context menu of the page "Camino" in the page tree, with the
            entry "Show" (marked)

#.  Preview button in the top bar

    *   You can preview the page via clicking the button in the top bar.

    ..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/PreviewButton.png
        :zoom: lightbox
        :alt: Module "Content > Layout" of the page "Camino", with the button
            "View webpage" (marked) in the docheader
