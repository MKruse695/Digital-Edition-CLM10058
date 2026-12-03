<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    version="2.0"
    exclude-result-prefixes="xsl tei xs">
    <xsl:import href="./partials/html_navbar.xsl"/>
    <xsl:import href="./partials/html_head.xsl"/>
    <xsl:import href="./partials/html_footer.xsl"/>
    <xsl:import href="./partials/blockquote.xsl"/>
    <xsl:import href="./partials/zotero.xsl"/>
    <xsl:output encoding="UTF-8" media-type="text/html" method="html" version="5.0" indent="yes" omit-xml-declaration="yes"/>

    <xsl:template match="/">
        <xsl:variable name="doc_title" select="'Blattübersicht'"/>
        <html class="h-100" lang="{$default_lang}">
            <head>
                <xsl:call-template name="html_head">
                    <xsl:with-param name="html_title" select="concat($doc_title, ' – ', $project_short_title)"/>
                </xsl:call-template>
                <xsl:call-template name="zoterMetaTags">
                    <xsl:with-param name="pageId" select="'toc.html'"/>
                    <xsl:with-param name="zoteroTitle" select="$doc_title"/>
                </xsl:call-template>
            </head>
            <body class="d-flex flex-column h-100">
                <xsl:call-template name="nav_bar"/>
                <main id="main" tabindex="-1" class="flex-shrink-0 flex-grow-1">
                    <nav aria-label="breadcrumb" class="container page-breadcrumb">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="index.html"><xsl:value-of select="$project_short_title"/></a></li>
                            <li class="breadcrumb-item active" aria-current="page" data-i18n="navbar__toc">Blattübersicht</li>
                        </ol>
                    </nav>
                    <div class="container">
                        <h1 class="page-title" data-i18n="navbar__toc">Blattübersicht</h1>
                        <p class="toc-intro" data-i18n="toc__intro">Alle Blätter der Edition mit Vorschaubild. Ein Klick öffnet Transkription und Faksimile.</p>
                        <ol class="folio-grid">
                            <xsl:for-each select="collection('../data/editions?select=fol*.xml')/tei:TEI">
                                <xsl:sort select="@xml:id"/>
                                <xsl:variable name="f" select="replace(@xml:id, '\.xml$', '.html')"/>
                                <xsl:variable name="thumb" select="replace(string(.//tei:facsimile//tei:graphic[1]/@url), '/full/full/0/default\.jpg$', '/full/300,/0/default.jpg')"/>
                                <xsl:variable name="txt" select="normalize-space(string-join(.//tei:body//tei:p[1]//text(), ''))"/>
                                <xsl:variable name="np" select="count(distinct-values(.//tei:persName[@ref]/@ref))"/>
                                <xsl:variable name="no" select="count(distinct-values(.//tei:placeName[@ref]/@ref))"/>
                                <li class="folio-card">
                                    <a href="{$f}">
                                        <span class="folio-thumb">
                                            <img src="{$thumb}" alt="" loading="lazy" width="300" height="420"/>
                                        </span>
                                        <span class="folio-title"><xsl:value-of select="tei:teiHeader//tei:title[1]"/></span>
                                    </a>
                                    <span class="folio-incipit" lang="la">
                                        <xsl:value-of select="concat(substring($txt, 1, 60), if (string-length($txt) gt 60) then ' …' else '')"/>
                                    </span>
                                    <span class="folio-counts">
                                        <span class="lang-de"><xsl:value-of select="$np"/> Personen, <xsl:value-of select="$no"/> Orte</span>
                                        <span class="lang-en"><xsl:value-of select="$np"/> persons, <xsl:value-of select="$no"/> places</span>
                                    </span>
                                    <xsl:if test="$f = 'fol154v.html'">
                                        <a class="folio-map" href="karte.html"><i class="bi bi-globe-europe-africa" aria-hidden="true"></i> <span data-i18n="toc__map_note">Kartenseite (Mappa Mundi)</span></a>
                                    </xsl:if>
                                </li>
                            </xsl:for-each>
                        </ol>
                        <div>
                            <xsl:call-template name="blockquote"><xsl:with-param name="pageId" select="'toc.html'"/></xsl:call-template>
                        </div>
                    </div>
                </main>
                <xsl:call-template name="html_footer"/>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
