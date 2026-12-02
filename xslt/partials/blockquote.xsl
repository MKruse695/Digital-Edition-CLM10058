<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns="http://www.w3.org/1999/xhtml"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="#all"
    version="2.0">
    <!-- Zitiervorschlag: zweisprachig, seitengenaue URL; Abrufdatum füllt js/cite.js -->
    <xsl:template name="blockquote">
        <xsl:param name="pageId" select="''"></xsl:param>
        <xsl:param name="customUrl" select="$base_url"></xsl:param>
        <xsl:variable name="fullUrl" select="concat($customUrl, $pageId)"/>
        <section class="cite-box">
            <div class="cite-head">
                <h2 data-i18n="common__cite">Zitiervorschlag</h2>
                <button type="button" class="btn btn-sm btn-link cite-copy" aria-live="polite">
                    <i class="bi bi-clipboard" aria-hidden="true"></i>
                    <span class="lang-de">Kopieren</span><span class="lang-en">Copy</span>
                </button>
            </div>
            <blockquote>
                <p class="mb-0 lang-de">Maximilian Kruse (Bearb.): Isidor von Sevilla, Etymologiae XIV („De terra“) und Mappa Mundi. Digitale Edition nach München, Bayerische Staatsbibliothek, Clm 10058. Berlin 2026. URL: <a href="{$fullUrl}"><xsl:value-of select="$fullUrl"/></a><span class="cite-accessed"> (abgerufen am <span class="cite-date" data-locale="de-DE"></span>)</span>.</p>
                <p class="mb-0 lang-en">Maximilian Kruse (ed.): Isidore of Seville, Etymologiae XIV (“De terra”) and Mappa Mundi. Digital edition of Munich, Bavarian State Library, Clm 10058. Berlin 2026. URL: <a href="{$fullUrl}"><xsl:value-of select="$fullUrl"/></a><span class="cite-accessed"> (accessed <span class="cite-date" data-locale="en-GB"></span>)</span>.</p>
            </blockquote>
        </section>
    </xsl:template>
</xsl:stylesheet>
