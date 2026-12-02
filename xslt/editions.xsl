<?xml version="1.0" encoding="UTF-8"?>
<!-- Textedition: eine HTML-Seite pro Blatt (data/editions/fol*.xml), Text neben dem IIIF-Faksimile.
     Personen- und Ortsnamen werden zu klickbaren Elementen; die Karteninfos stammen aus den Registern. -->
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
    <xsl:import href="./partials/register_lookup.xsl"/>
    <!-- indent="no": Leerzeichen im Handschriftentext dürfen nicht verändert werden -->
    <xsl:output encoding="UTF-8" media-type="text/html" method="html" version="5.0" indent="no" omit-xml-declaration="yes"/>

    <xsl:variable name="prev" select="replace(tokenize(data(tei:TEI/@prev), '/')[last()], '\.xml$', '.html')"/>
    <xsl:variable name="next" select="replace(tokenize(data(tei:TEI/@next), '/')[last()], '\.xml$', '.html')"/>
    <xsl:variable name="teiSource" select="data(tei:TEI/@xml:id)"/>
    <xsl:variable name="link" select="replace($teiSource, '\.xml$', '.html')"/>
    <xsl:variable name="doc_title" select="string(.//tei:titleStmt/tei:title[1])"/>
    <xsl:variable name="info_url" select="replace(string(.//tei:facsimile//tei:graphic[1]/@url), '/full/full/0/default\.jpg$', '/info.json')"/>

    <xsl:template match="/">
        <html class="h-100" lang="{$default_lang}">
            <head>
                <xsl:call-template name="html_head">
                    <xsl:with-param name="html_title" select="concat($doc_title, ' – ', $project_short_title)"/>
                </xsl:call-template>
                <xsl:call-template name="zoterMetaTags">
                    <xsl:with-param name="pageId" select="$link"/>
                    <xsl:with-param name="zoteroTitle" select="$doc_title"/>
                </xsl:call-template>
                <link rel="stylesheet" href="css/edition.css" type="text/css"/>
            </head>
            <body class="d-flex flex-column h-100">
                <xsl:call-template name="nav_bar"/>
                <main id="main" tabindex="-1" class="flex-shrink-0 flex-grow-1">
                    <!-- Leseleiste: alles, was das Lesen betrifft; Blattwechsel an den Rändern -->
                    <div class="reading-bar">
                        <div class="reading-bar-inner container-fluid px-4">
                            <a class="rb-edge {if (ends-with($prev, '.html')) then '' else 'disabled'}"
                                href="{if (ends-with($prev, '.html')) then $prev else '#'}" data-i18n="[title]text__prev;[aria-label]text__prev">
                                <i class="bi bi-chevron-left" aria-hidden="true"></i>
                            </a>
                            <h1 class="rb-title"><xsl:value-of select="$doc_title"/></h1>
                            <select id="folioSelect" class="form-select form-select-sm rb-select" data-i18n="[aria-label]text__jump">
                                <xsl:for-each select="collection('../data/editions?select=fol*.xml')/tei:TEI">
                                    <xsl:sort select="@xml:id"/>
                                    <xsl:variable name="f" select="replace(@xml:id, '\.xml$', '.html')"/>
                                    <option value="{$f}">
                                        <xsl:if test="$f = $link"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>
                                        <xsl:value-of select="tei:teiHeader//tei:title[1]"/>
                                    </option>
                                </xsl:for-each>
                            </select>
                            <div class="rb-tools">
                                <button type="button" class="rb-btn active" id="toggleFacs" aria-pressed="true">
                                    <i class="bi bi-image" aria-hidden="true"></i> <span class="rb-label" data-i18n="text__facs_toggle">Faksimile</span>
                                </button>
                                <button type="button" class="rb-btn active" id="toggleLines" aria-pressed="true">
                                    <i class="bi bi-text-left" aria-hidden="true"></i> <span class="rb-label" data-i18n="text__lines">Zeilen wie in der Handschrift</span>
                                </button>
                                <button type="button" class="rb-btn active" id="toggleSide" aria-pressed="true" aria-controls="sideCol">
                                    <i class="bi bi-layout-sidebar-reverse" aria-hidden="true"></i> <span class="rb-label" data-i18n="rb__side">Personen und Orte</span>
                                </button>
                                <xsl:if test="$link = 'fol154v.html'">
                                    <a class="rb-btn" href="karte.html">
                                        <i class="bi bi-globe-europe-africa" aria-hidden="true"></i> <span class="rb-label" data-i18n="navbar__map">Karte</span>
                                    </a>
                                </xsl:if>
                                <a class="rb-btn" href="#cite">
                                    <i class="bi bi-quote" aria-hidden="true"></i> <span class="rb-label" data-i18n="rb__cite">Zitieren</span>
                                </a>
                                <a class="rb-btn" href="{$teiSource}" data-i18n="[title]common__download_xml">
                                    <i class="bi bi-filetype-xml" aria-hidden="true"></i><span class="visually-hidden">TEI/XML</span>
                                </a>
                            </div>
                            <a class="rb-edge {if (ends-with($next, '.html')) then '' else 'disabled'}"
                                href="{if (ends-with($next, '.html')) then $next else '#'}" data-i18n="[title]text__next;[aria-label]text__next">
                                <i class="bi bi-chevron-right" aria-hidden="true"></i>
                            </a>
                        </div>
                    </div>
                    <nav aria-label="breadcrumb" class="container-fluid px-4 page-breadcrumb">
                        <ol class="breadcrumb mb-2">
                            <li class="breadcrumb-item">
                                <a href="index.html"><xsl:value-of select="$project_short_title"/></a>
                            </li>
                            <li class="breadcrumb-item">
                                <a href="toc.html" data-i18n="navbar__toc">Blattübersicht</a>
                            </li>
                            <li class="breadcrumb-item active" aria-current="page">
                                <xsl:value-of select="$doc_title"/>
                            </li>
                        </ol>
                    </nav>
                    <div class="container-fluid px-4">
                        <p class="edition-hint">
                            <i class="bi bi-info-circle"></i> <span data-i18n="text__hint">Klicken Sie auf einen Personen- oder Ortsnamen.</span>
                            <span class="ms-3 entity-legend"><span class="ent person" data-i18n="ent__person">Person</span> <span class="ent place" data-i18n="ent__place">Ort</span></span>
                        </p>
                        <xsl:variable name="cols" select=".//tei:body//tei:cb"/>
                        <xsl:variable name="graphic_n" select="string(.//tei:facsimile//tei:graphic[1]/@n)"/>
                        <xsl:variable name="ents" select=".//tei:body//*[self::tei:persName or self::tei:placeName][@ref]"/>
                        <div class="edition-grid with-side" id="editionRow">
                            <section class="panel text-col" id="textCol" aria-labelledby="panelText">
                                <div class="panel-head">
                                    <h2 class="panel-title" id="panelText" data-i18n="panel__text">Transkription</h2>
                                    <xsl:if test="exists($cols)">
                                        <span class="panel-meta"><span data-i18n="text__col">Sp.</span><xsl:text> </xsl:text>
                                            <xsl:value-of select="if (count($cols) gt 1) then concat($cols[1]/@n, '–', $cols[last()]/@n) else $cols[1]/@n"/></span>
                                    </xsl:if>
                                </div>
                                <!-- ms-cols: Blatt mit zwei Spalten -> in der Zeilenansicht nebeneinander wie in der Handschrift -->
                                <div id="textPane" class="text-pane lines{if (count($cols) gt 1) then ' ms-cols' else ''}" lang="la">
                                    <xsl:apply-templates select=".//tei:body"/>
                                </div>
                            </section>
                            <section class="panel facs-col" id="facsCol" aria-labelledby="panelFacs">
                                <div class="panel-head">
                                    <h2 class="panel-title" id="panelFacs" data-i18n="text__facs_toggle">Faksimile</h2>
                                    <a class="panel-meta" target="_blank" rel="noopener"
                                        href="https://www.digitale-sammlungen.de/de/view/{substring-before($graphic_n, '_')}?page={number(substring-after($graphic_n, '_'))}"
                                        data-i18n="[title]text__facs_credit">
                                        <xsl:text>BSB, Clm 10058 </xsl:text><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i>
                                    </a>
                                </div>
                                <div id="osd" data-info="{$info_url}"></div>
                            </section>
                            <aside class="panel side-col" id="sideCol" aria-labelledby="panelSide">
                                <div class="panel-head">
                                    <h2 class="panel-title" id="panelSide" data-i18n="side__title">Auf diesem Blatt</h2>
                                </div>
                                <div class="side-body">
                                    <xsl:choose>
                                        <xsl:when test="exists($ents)">
                                            <xsl:call-template name="side_list">
                                                <xsl:with-param name="items" select="$ents[self::tei:persName]"/>
                                                <xsl:with-param name="kind" select="'person'"/>
                                            </xsl:call-template>
                                            <xsl:call-template name="side_list">
                                                <xsl:with-param name="items" select="$ents[self::tei:placeName]"/>
                                                <xsl:with-param name="kind" select="'place'"/>
                                            </xsl:call-template>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <p class="side-empty" data-i18n="side__none">Auf diesem Blatt sind keine Personen oder Orte ausgezeichnet.</p>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </div>
                            </aside>
                        </div>
                        <div id="cite">
                            <xsl:call-template name="blockquote">
                                <xsl:with-param name="pageId" select="$link"/>
                            </xsl:call-template>
                        </div>
                    </div>
                    <!-- Informationskarten der auf diesem Blatt vorkommenden Personen und Orte -->
                    <div id="entityCards" hidden="hidden">
                        <xsl:for-each-group select=".//tei:body//*[self::tei:persName or self::tei:placeName][@ref]" group-by="substring-after(@ref, '#')">
                            <xsl:call-template name="entity_card">
                                <xsl:with-param name="id" select="current-grouping-key()"/>
                            </xsl:call-template>
                        </xsl:for-each-group>
                    </div>
                </main>
                <xsl:call-template name="html_footer"/>
                <script src="vendor/openseadragon-bin-4.1.1/openseadragon.min.js"></script>
                <script src="js/edition.js"></script>
            </body>
        </html>
    </xsl:template>

    <!-- ===== TEI -> HTML ===== -->
    <xsl:template match="tei:body | tei:div">
        <xsl:apply-templates/>
    </xsl:template>
    <xsl:template match="tei:pb"/>
    <xsl:template match="tei:cb">
        <h2 class="col-label"><span data-i18n="text__col">Sp.</span><xsl:text> </xsl:text><xsl:value-of select="@n"/></h2>
    </xsl:template>
    <xsl:template match="tei:p">
        <p class="tei-p"><xsl:apply-templates/></p>
    </xsl:template>
    <xsl:template match="tei:lb">
        <xsl:if test="@break = 'no'"><span class="hy" aria-hidden="true">-</span></xsl:if>
        <span class="lb">
            <xsl:attribute name="data-break" select="if (@break = 'no') then 'no' else 'yes'"/>
            <xsl:if test="number(@n) = 1 or number(@n) mod 5 = 0">
                <xsl:attribute name="data-n" select="@n"/>
            </xsl:if>
        </span>
    </xsl:template>
    <xsl:template match="tei:persName[@ref] | tei:placeName[@ref]">
        <xsl:variable name="id" select="substring-after(@ref, '#')"/>
        <xsl:variable name="kind" select="if (self::tei:persName) then 'person' else 'place'"/>
        <span class="entity {$kind}" id="{@xml:id}" data-ref="{$id}" data-kind="{$kind}" tabindex="0" role="button">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
    <xsl:template match="tei:note">
        <span class="editorial-note"> [<xsl:apply-templates/>] </span>
    </xsl:template>

    <!-- ===== Informationskarte zu einem Registereintrag ===== -->
    <xsl:template name="entity_card">
        <xsl:param name="id"/>
        <xsl:variable name="e" select="tei:register_entry($id)"/>
        <template id="ent-{$id}">
            <div class="ent-card">
                <div class="small text-muted">
                    <span data-i18n="{if ($e/self::tei:person) then 'ent__person' else 'ent__place'}"></span>
                    <xsl:if test="$e/@type">
                        <xsl:text> · </xsl:text><span data-i18n="type__{$e/@type}"><xsl:value-of select="$e/@type"/></span>
                    </xsl:if>
                </div>
                <h3 class="h6 mb-2"><xsl:value-of select="($e/tei:persName | $e/tei:placeName)[1]"/></h3>
                <dl class="ent-dl">
                    <xsl:if test="($e/tei:persName | $e/tei:placeName)[@type = 'variant']">
                        <dt data-i18n="ent__variants">Belegformen</dt>
                        <dd><xsl:value-of select="string-join(($e/tei:persName | $e/tei:placeName)[@type = 'variant'], ', ')"/></dd>
                    </xsl:if>
                    <dt data-i18n="ent__authority">Normdaten</dt>
                    <dd>
                        <xsl:choose>
                            <xsl:when test="$e/tei:idno">
                                <xsl:for-each select="$e/tei:idno">
                                    <a href="{.}" target="_blank" rel="noopener"><xsl:value-of select="tei:auth_label(@subtype)"/> <i class="bi bi-box-arrow-up-right small"></i></a>
                                    <xsl:if test="position() != last()"><xsl:text> · </xsl:text></xsl:if>
                                </xsl:for-each>
                            </xsl:when>
                            <xsl:otherwise><span class="text-muted" data-i18n="ent__no_authority">keine Normdaten</span></xsl:otherwise>
                        </xsl:choose>
                    </dd>
                    <xsl:if test="$e/tei:noteGrp/tei:note[@type = 'map']">
                        <dt data-i18n="ent__on_map">Auf der Karte</dt>
                        <dd>
                            <xsl:for-each select="$e/tei:noteGrp/tei:note[@type = 'map']">
                                <a href="karte.html?hl={substring-after(@target, '#')}"><i class="bi bi-geo-alt"></i> <xsl:value-of select="."/></a>
                                <xsl:if test="position() != last()"><br/></xsl:if>
                            </xsl:for-each>
                        </dd>
                    </xsl:if>
                </dl>
                <a class="btn btn-sm btn-outline-primary" href="{$id}.html">
                    <span data-i18n="ent__page">Registereintrag</span>
                    <xsl:text> (</xsl:text><xsl:value-of select="count($e/tei:noteGrp/tei:note[@type = 'mentions'])"/><xsl:text>)</xsl:text>
                </a>
            </div>
        </template>
    </xsl:template>

    <!-- ===== Seitenleiste: Personen bzw. Orte dieses Blatts, in der Reihenfolge des ersten Vorkommens ===== -->
    <xsl:template name="side_list">
        <xsl:param name="items"/>
        <xsl:param name="kind"/>
        <xsl:if test="exists($items)">
            <xsl:variable name="ids" select="distinct-values($items/substring-after(@ref, '#'))"/>
            <h3 class="side-h">
                <span data-i18n="{if ($kind = 'person') then 'toc__persons' else 'toc__places'}"><xsl:value-of select="if ($kind = 'person') then 'Personen' else 'Orte'"/></span>
                <span class="side-count"><xsl:value-of select="count($ids)"/></span>
            </h3>
            <ul class="side-list">
                <xsl:for-each-group select="$items" group-by="substring-after(@ref, '#')">
                    <xsl:variable name="id" select="current-grouping-key()"/>
                    <xsl:variable name="e" select="tei:register_entry($id)"/>
                    <xsl:variable name="map" select="$e/tei:noteGrp/tei:note[@type = 'map'][1]"/>
                    <li>
                        <button type="button" class="side-ent {$kind}" data-ref="{$id}" data-i18n="[title]side__show">
                            <span class="side-name"><xsl:value-of select="(($e/tei:persName | $e/tei:placeName)[1], normalize-space(current-group()[1]))[1]"/></span>
                            <span class="side-n"><xsl:value-of select="count(current-group())"/>×</span>
                        </button>
                        <span class="side-links">
                            <a href="{$id}.html" data-i18n="side__register">Register</a>
                            <xsl:if test="$map">
                                <a href="karte.html?hl={substring-after($map/@target, '#')}"><i class="bi bi-geo-alt" aria-hidden="true"></i> <span data-i18n="side__map">Karte</span></a>
                            </xsl:if>
                        </span>
                    </li>
                </xsl:for-each-group>
            </ul>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
