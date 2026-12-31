:navigation-title: TypoScript
..  include:: /Includes.rst.txt
..  _site-management-typoscript:

=========================
TypoScript module (Sites)
=========================

The TypoScript backend module can be used to debug the TypoScript configuration
that you provided via your site as described in
:ref:`"Hello world" example in TypoScript <t3start:typoscript-hello-world>`
or via your site set as described in the Site Package Tutorial, chapter
:ref:`The TypoScript-only version <t3sitepackage:make-typoscript-available>`.

Before TYPO3 v13, TypoScript was set in database records called "TypoScript
records". It is still possible to do this, and you will see it in older documentation
and installations that have been updated but not yet refactored. The TypoScript
backend module can be used to manage these TypoScript records, see
the TypoScript Reference in chapter
:ref:`TypoScript backend module <t3tsref:typoscript-syntax-typoscript-templates-structure>`.

In the context of this guide, we concentrate on the new way of providing TypoScript
via the site.

The TypoScript module consists of the following submodules. You can switch them
in the docheader:

..  figure:: /Images/GeneratedScreenshots/FirstProject/Settings/TypoScriptModuleMenu.png
    :zoom: lightbox
    :alt: Open menu (marked) in the docheader of the TypoScript module, with
        the submodules "TypoScript Overview", "Constant Editor", "Edit
        TypoScript Record", "Active TypoScript", and "Included TypoScript"

    Switch between the TypoScript submodules in the docheader

..  contents::

..  _site-management-typoscript-overview:

TypoScript Overview
===================

Global overview of all pages with active TypoScript definitions (TypoScript
records and site sets). Useful if you have more than one site or more than one
TypoScript record in one site.

..  _site-management-typoscript-constant-editor:

Constant Editor
===============

Before site settings were introduced in TYPO3 13, TypoScript constants were
values that were defined in one place that could then be reused across TypoScript definitions.

Constants can still be used for backward compatibility reasons, but the
Constant Editor is not available if you are using site sets. Unlike
site settings, TypoScript constants are only available in TypoScript.

It is therefore recommended to always use site settings.

..  _site-management-typoscript-record-editor:

Edit TypoScript record
======================

Only available if TypoScript records are being used. This module can be used to
edit those records. Since this guide focuses on managing TypoScript within the site,
this module is out of scope. For further information about TypoScript records,
see the TypoScript reference,
chapter :ref:`Submodule "Edit TypoScript Record" <t3tsref:typoscript_module_edit>`.

..  _site-management-typoscript-active:

Active TypoScript
=================

This module can be used to debug active TypoScript. During loading and
pre-compiling, TypoScript configuration can override or unset definitions made in
another file.

How exactly this happens depends on things like dependencies between the used
site sets.

For example, if a site set in your site package configures:

..  code-block:: typoscript
    :caption: EXT:my_sitepackage/Configuration/Sets/Main/setup.typoscript

    page.20 = TEXT
    page.20.value = Apple

And the set of another extension configures:

..  code-block:: typoscript
    :caption: EXT:my_extension/Configuration/Sets/BananaSet/setup.typoscript

    page.20 = TEXT
    page.20.value = Banana

It depends on how these sets are loaded whether the `page.20.value` ends up
being set to "Banana" or "Apple".

If the site set of our site package **depends** on the Banana set, the
SitePackage set **overrides** the Banana set and the Active TypoScript submodule
will show you the value "Apple".

This module therefore shows you the compiled version of the TypoScript.

..  versionadded:: 15.0
    :changelog: feature-111712-1796979067

    The submodule shows where a property is defined.

To find out where the value comes from, click on the name of the property:

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/ActiveTypoScript.png
    :zoom: lightbox
    :alt: The setup in the submodule "Active TypoScript", with "page" and "20"
        expanded, and the name of the property "value" (marked), which is set
        to "Apple"

    Click on the name of a property to see where it is defined

The list "Defined in" contains every definition of the property with the name of
the set, the file, and the line number:

..  figure:: /Images/GeneratedScreenshots/Concepts/Backend/ActiveTypoScriptDefinedIn.png
    :zoom: lightbox
    :alt: The list "Defined in" (marked) with two entries: line 2 of the file
        setup.typoscript in the set "my-vendor/banana-set", and line 2 of the
        file setup.typoscript in the set "my-vendor/apple-set"

    The set with "Apple" comes last, so it overrides the set with "Banana"

The definitions are listed in the order in which TYPO3 evaluates them. The last
one sets the final value, here "Apple". You can also see this list when you
hover over the name of the property.

The module can also be used to simulate what happens if certain
:ref:`TypoScript Conditions <t3tsref:typoscript-syntax-implementing-custom-conditions>`
are being met or how site settings / TypoScript constants are replaced.

Chapter :ref:`Debug the TypoScript in the backend module "Active
TypoScript" <typoscript-active-debug>` demonstrates the usage of this module in
a concrete example.

..  _site-management-typoscript-included:

Included TypoScript
===================

This submodule is helpful in debugging in which order TypoScript files were
included and :ref:`@import <t3tsref:typoscript-syntax-import>` statements were
resolved.

If you only want to know where the "Banana" from the example was overridden,
:ref:`Active TypoScript <site-management-typoscript-active>` shows you this
directly. Use "Included TypoScript" to see the order of all included files.

This module is also described in the TypoScript reference, chapter
:ref:`Submodule "Included TypoScript" <t3tsref:typoscript-syntax-typoscript-templates-structure-analyzer>`.
