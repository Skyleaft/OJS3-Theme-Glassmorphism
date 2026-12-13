{**
 * @file templates/frontend/pages/article.tpl
 *
 * Glass Theme — Article detail page
 * Layout: main content (title, abstract, galleys) + glass sidebar (metadata)
 *}

{include file="frontend/components/header.tpl" pageTitleTranslated=$publication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}

<main id="main-content" class="page-fade">
    <div class="article-layout">

        {* ── Main column ──────────────────────────────────────────────────────── *}
        <div class="article-main">

            {* Section label *}
            {if $section}
                <div class="article-card-section" style="margin-bottom:.75rem;font-size:.75rem;">
                    {$section->getLocalizedTitle()|escape}
                </div>
            {/if}

            <h1 class="article-title">
                {$publication->getLocalizedData('title')|escape}
            </h1>
            {if $publication->getLocalizedData('subtitle')}
                <p style="font-size: 1.15rem; color: var(--glass-text-muted); margin-top: -.75rem; margin-bottom: 1.25rem; line-height: 1.45;">
                    {$publication->getLocalizedSubTitle(null, 'html')|strip_unsafe_html}
                </p>
            {/if}

            {* Authors *}
            {assign var="authors" value=$publication->getData('authors')}
            {if $authors}
                <div class="article-authors-list" style="margin-bottom:1.75rem;">
                    {foreach from=$authors item=author}
                        <span class="author-chip">
                            {$author->getFullName()|escape}
                            {if $author->getOrcid()}
                                <a href="{$author->getOrcid()|escape}" target="_blank" rel="noopener noreferrer" class="orcid-icon" aria-label="ORCID iD" style="display:inline-flex;align-items:center;color:#a6ce39;margin-left:0.35rem;vertical-align:middle;">
                                    <svg width="14" height="14" viewBox="0 0 256 256" fill="currentColor">
                                        <path d="M128 0C57.3 0 0 57.3 0 128s57.3 128 128 128 128-57.3 128-128S198.7 0 128 0zm-38.6 195.8H64.9V85.7h24.5v110.1zm-12.3-125c-8.2 0-14.8-6.6-14.8-14.8s6.6-14.8 14.8-14.8 14.8 6.6 14.8 14.8-6.6 14.8-14.8 14.8zm118.8 77.2c0 30-19.3 47.8-49 47.8h-37.6V85.7h40.5c28.3 0 46.1 17.5 46.1 47.4zm-62.5-30.8v61.7h13.9c18.5 0 26.6-10.7 26.6-30.8 0-20.3-8.1-30.9-26.6-30.9h-13.9z"/>
                                    </svg>
                                </a>
                            {/if}
                            {if $author->getLocalizedData('affiliation')}
                                <span style="opacity:.6;margin-left:.15rem;">
                                    · {$author->getLocalizedData('affiliation')|escape|truncate:35:"…"}
                                </span>
                            {/if}
                        </span>
                    {/foreach}
                </div>
            {/if}

            {* DOI badge *}
            {assign var="doiObject" value=$publication->getData('doiObject')}
            {if $doiObject}
                {assign var="doiUrl" value=$doiObject->getData('resolvingUrl')}
                {assign var="doiValue" value=$doiObject->getData('doi')}
                <div style="margin-bottom:1.5rem;">
                    <a href="{$doiUrl|escape}" class="badge badge-accent"
                        target="_blank" rel="noopener noreferrer" style="font-size:.75rem;">
                        DOI: {$doiValue|escape}
                    </a>
                </div>
            {/if}

            {* Abstract *}
            {if $publication->getLocalizedData('abstract')}
                <div class="glass-card abstract-section reveal">
                    <h2>{translate key="article.abstract"}</h2>
                    <div class="article-content">{$publication->getLocalizedData('abstract')|strip_unsafe_html}</div>
                </div>
            {/if}

            {* Keywords *}
            {assign var="keywords" value=$publication->getLocalizedData('keywords')}
            {if !empty($keywords)}
                <div class="reveal" style="margin-bottom:2rem;">
                    <div style="font-size:.75rem;font-weight:700;letter-spacing:.1em;text-transform:uppercase;
                        color:var(--color-accent-light);margin-bottom:.6rem;">
                        {translate key="article.subject"}
                    </div>
                    <div style="display:flex;flex-wrap:wrap;gap:.4rem;">
                        {foreach from=$keywords item=kw}
                            <span class="badge badge-accent">{if is_array($kw)}{$kw.name|escape}{else}{$kw|escape}{/if}</span>
                        {/foreach}
                    </div>
                </div>
            {/if}

            {* Data Availability Statement (OJS 3.4/3.5) *}
            {if $publication->getLocalizedData('dataAvailability')}
                <div class="glass-card reveal" id="data-availability-statement" style="padding:1.5rem;margin-bottom:2rem;">
                    <div class="sidebar-title">{translate key="submission.dataAvailability"}</div>
                    <div class="article-content" style="font-size:.875rem;color:var(--glass-text-muted);line-height:1.7;">
                        {$publication->getLocalizedData('dataAvailability')|strip_unsafe_html}
                    </div>
                </div>
            {/if}



            {* Citations / References *}
            {if $publication->getData('citationsRaw')}
                <div class="glass-card reveal" style="padding:1.5rem;">
                    <div class="sidebar-title">{translate key="submission.citations"}</div>
                    <div style="font-size:.825rem;color:var(--glass-text-muted);
                            line-height:1.8;white-space:pre-line;">
                        {$publication->getData('citationsRaw')|escape|nl2br}
                    </div>
                </div>
            {/if}

            {call_hook name="Templates::Article::Main"}

        </div>

        {* ── Glass Sidebar ─────────────────────────────────────────────────────── *}
        <aside class="article-sidebar reveal reveal-delay-2"
            aria-label="{translate key='plugins.themes.glassTheme.articleInfo'}">

            {* Galleys / Download buttons *}
            {assign var="articleGalleys" value=$publication->getData('galleys')}
            {if $articleGalleys}
                <div class="glass-card sidebar-section" style="padding: 1.25rem;">
                    <div class="sidebar-title">{translate key="submission.downloads"}</div>
                    <div style="display: flex; flex-direction: column; gap: .75rem; margin-top: .75rem;">
                        {foreach from=$articleGalleys item=galley}
                            <a class="glass-btn glass-btn-primary"
                                style="width: 100%; justify-content: flex-start; padding: .6rem 1rem; border-radius: .6rem; font-weight: 600;"
                                href="{url page="article" op="view" path=$article->getBestId()|to_array:$galley->getBestGalleyId()}"
                                aria-label="{translate key='submission.download'} {$galley->getGalleyLabel()|escape}">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2.5" style="margin-right: .5rem;">
                                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                    <polyline points="14 2 14 8 20 8"></polyline>
                                    <line x1="16" y1="13" x2="8" y2="13"></line>
                                    <line x1="16" y1="17" x2="8" y2="17"></line>
                                </svg>
                                {$galley->getGalleyLabel()|escape}
                            </a>
                        {/foreach}
                    </div>
                </div>
            {/if}

            {* Article metadata *}
            <div class="glass-card sidebar-section">
                <div class="sidebar-title">{translate key="plugins.themes.glassTheme.articleInfo"}</div>

                {if $issue}
                    <div class="meta-row">
                        <span class="meta-label">{translate key="issue.issue"}</span>
                        <span class="meta-value">
                            <a href="{url page='issue' op='view' path=$issue->getBestIssueId()}"
                                style="color:var(--color-accent-light);text-decoration:none;">
                                Vol. {$issue->getVolume()} No. {$issue->getNumber()}
                            </a>
                        </span>
                    </div>
                {/if}

                {if $publication->getData('datePublished')}
                    <div class="meta-row">
                        <span class="meta-label">{translate key="submissions.published"}</span>
                        <span
                            class="meta-value">{$publication->getData('datePublished')|date_format:$dateFormatShort}</span>
                    </div>
                {/if}

                {if $publication->getData('pages')}
                    <div class="meta-row">
                        <span class="meta-label">{translate key="submission.pages"}</span>
                        <span class="meta-value">{$publication->getData('pages')|escape}</span>
                    </div>
                {/if}

                {if $doiObject}
                    <div class="meta-row">
                        <span class="meta-label">DOI</span>
                        <span class="meta-value" style="word-break:break-all;">
                            <a href="{$doiUrl|escape}" target="_blank"
                                rel="noopener noreferrer" style="color:var(--color-accent-light);text-decoration:none;">
                                {$doiValue|truncate:30:"…"|escape}
                            </a>
                        </span>
                    </div>
                {/if}
            </div>

            {* License *}
            {if $publication->getData('licenseUrl')}
                <div class="glass-card-sm sidebar-section" style="padding:1.25rem;border-radius:.625rem;">
                    <div class="sidebar-title">{translate key="submission.license"}</div>
                    <a href="{$publication->getData('licenseUrl')|escape}" target="_blank" rel="noopener noreferrer"
                        style="font-size:.78rem;color:var(--color-accent-light);text-decoration:none;">
                        {if $ccLicenseBadge}
                            {$ccLicenseBadge}
                        {else}
                            {translate key="submission.license.view"}
                        {/if}
                    </a>
                </div>
            {/if}

            {* How to cite *}
            {if $citation}
                <div class="glass-card-sm sidebar-section" style="padding:1.25rem;border-radius:.625rem;">
                    <div class="sidebar-title">{translate key="submission.howToCite"}</div>
                    <div class="citation_output" style="font-size:.775rem;color:var(--glass-text-muted);line-height:1.65;">
                        {$citation}
                    </div>
                    {if $citationArgs}
                        <div style="margin-top:.75rem;">
                            <a href="{url page="citationstylelanguage" op="get" path=$citationArgs.submissionId|to_array:$citationArgs.citationStyle:json}" class="sidebar-link" style="font-size:.75rem;color:var(--color-accent-light);text-decoration:none;">
                                {translate key="submission.howToCite.citationFormats"}
                            </a>
                        </div>
                    {/if}
                </div>
            {else}
                <div class="glass-card-sm sidebar-section" style="padding:1.25rem;border-radius:.625rem;">
                    <div class="sidebar-title">{translate key="submission.howToCite"}</div>
                    <p style="font-size:.775rem;color:var(--glass-text-muted);line-height:1.65;">
                        {foreach from=$authors item=author name=al}
                            {$author->getFullName()|escape}{if not $smarty.foreach.al.last}, {/if}
                        {/foreach}
                        ({$publication->getData('datePublished')|date_format:"%Y"}).
                        {$publication->getLocalizedData('title')|escape}.
                        <em>{$currentJournal->getLocalizedName()|escape}</em>,
                        {if $issue}
                            {$issue->getVolume()}({$issue->getNumber()})
                            {if $publication->getData('pages')}, {$publication->getData('pages')|escape}{/if}.
                        {/if}
                        {if $doiObject}
                            {$doiUrl|escape}
                        {/if}
                    </p>
                </div>
            {/if}

            {call_hook name="Templates::Article::Details"}

        </aside>
    </div>
</main>

{call_hook name="Templates::Article::Footer::PageFooter"}

{include file="frontend/components/footer.tpl"}