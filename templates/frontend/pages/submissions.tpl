{**
 * @file templates/frontend/pages/submissions.tpl
 *
 * Glass Theme — Submissions page (OJS 3.5 compatible)
 *
 * @uses $currentContext Journal|Press The current journal or press
 * @uses $sections array Active sections for this context
 * @uses $submissionChecklist string|array Submission preparation checklist
 * @uses $submissionChecklistAfterContent string Optional content after the checklist
 *}

{include file="frontend/components/header.tpl" pageTitle="about.submissions"}

<main id="main-content" class="page-fade">

    {* ── Submissions Hero ─────────────────────────────────────────────────── *}
    <section class="search-hero" aria-labelledby="submissions-heading">
        <div class="hero-orb hero-orb-2" aria-hidden="true"
            style="width:300px;height:300px;bottom:-60px;left:15%;opacity:.5;"></div>

        <div style="position:relative;z-index:1;">
            <span class="section-eyebrow">{translate key="about.aboutTheJournal"}</span>
            <h1 class="section-title" id="submissions-heading" style="margin:.5rem 0 1.5rem;">
                {translate key="about.submissions"}
            </h1>
        </div>
    </section>

    <section class="section" style="padding-top: 0;">
        <div class="page-container">

            {* 1. Online Submissions Action / Status *}
            <div class="glass-card"
                style="padding: 2.5rem; margin-bottom: 2rem; border-left: 4px solid var(--color-accent);">
                {if ($sections|@count == 0) || $currentContext->getData('disableSubmissions')}
                    <div style="display: flex; align-items: center; gap: 1rem;">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" aria-hidden="true"
                            style="flex-shrink: 0; color: var(--color-accent-light);">
                            <circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="1.75" />
                            <path d="M12 8v4m0 4h.01" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
                        </svg>
                        <p style="color: var(--glass-text-muted); font-size: .95rem; margin: 0;">
                            {translate key="author.submit.notAccepting"}
                        </p>
                    </div>
                {else}
                    <div
                        style="display: flex; align-items: center; justify-content: space-between; gap: 2rem; flex-wrap: wrap;">
                        <div style="flex: 1; min-width: 280px;">
                            <h2 class="sidebar-title"
                                style="margin-bottom: .75rem; color: var(--glass-text); font-size: 1.1rem;">
                                {translate key="about.onlineSubmissions"}
                            </h2>
                            <p style="color: var(--glass-text-muted); font-size: .9rem; margin: 0;">
                                {if $isUserLoggedIn}
                                    {capture assign="newSubmission"}<a href="{url page="submission"}">{translate key="about.onlineSubmissions.newSubmission"}</a>{/capture}
                                    {capture assign="viewSubmissions"}<a href="{url page="submissions"}">{translate key="about.onlineSubmissions.viewSubmissions"}</a>{/capture}
                                    {translate key="about.onlineSubmissions.submissionActions" newSubmission=$newSubmission viewSubmissions=$viewSubmissions}
                                {else}
                                    {capture assign="login"}<a href="{url page="login"}">{translate key="about.onlineSubmissions.login"}</a>{/capture}
                                    {capture assign="register"}<a href="{url page="user" op="register"}">{translate key="about.onlineSubmissions.register"}</a>{/capture}
                                    {translate key="about.onlineSubmissions.registrationRequired" login=$login register=$register}
                                {/if}
                            </p>
                        </div>
                        <div style="display: flex; gap: .75rem; flex-wrap: wrap;">
                            {if $isUserLoggedIn}
                                <a href="{url page="submission"}" class="glass-btn glass-btn-primary">
                                    {translate key="about.onlineSubmissions.newSubmission"}
                                </a>
                                <a href="{url page="submissions"}" class="glass-btn glass-btn-ghost">
                                    {translate key="about.onlineSubmissions.viewSubmissions"}
                                </a>
                            {else}
                                <a href="{url page="login"}" class="glass-btn glass-btn-primary">
                                    {translate key="about.onlineSubmissions.login"}
                                </a>
                                <a href="{url page="user" op="register"}" class="glass-btn glass-btn-ghost">
                                    {translate key="about.onlineSubmissions.register"}
                                </a>
                            {/if}
                        </div>
                    </div>
                {/if}
            </div>

            {assign var="authorGuidelines" value=$currentContext->getLocalizedData('authorGuidelines')}
            {assign var="copyrightNotice" value=$currentContext->getLocalizedData('copyrightNotice')}
            {assign var="privacyStatement" value=$currentContext->getLocalizedData('privacyStatement')}
            {assign var="stepNum" value=0}

            <div class="article-layout" style="padding-top: 0;">
                <div class="article-main">

                    {* 2. Author Guidelines *}
                    {if $authorGuidelines}
                        {assign var="stepNum" value=$stepNum+1}
                        <div class="glass-card" id="authorGuidelines" style="padding: 2rem; margin-bottom: 2rem;">
                            <h2 class="sidebar-title"
                                style="margin-bottom: 1.5rem; display: flex; align-items: center; gap: .75rem;">
                                <span
                                    style="background: var(--color-accent); width: 24px; height: 24px; border-radius: 6px; display: inline-flex; align-items: center; justify-content: center; color: white; font-size: .7rem; flex-shrink: 0;">{$stepNum}</span>
                                <span>{translate key="about.authorGuidelines"}</span>
                                {include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}
                            </h2>
                            <div class="article-content" style="color: var(--glass-text-muted); line-height: 1.7;">
                                {$authorGuidelines}
                            </div>
                        </div>
                    {/if}

                    {* 3. Submission Checklist *}
                    {if $submissionChecklist}
                        {assign var="stepNum" value=$stepNum+1}
                        <div class="glass-card" style="padding: 2rem; margin-bottom: 2rem;">
                            <h2 class="sidebar-title"
                                style="margin-bottom: 1.5rem; display: flex; align-items: center; gap: .75rem;">
                                <span
                                    style="background: var(--color-accent); width: 24px; height: 24px; border-radius: 6px; display: inline-flex; align-items: center; justify-content: center; color: white; font-size: .7rem; flex-shrink: 0;">{$stepNum}</span>
                                <span>{translate key="about.submissionPreparationChecklist"}</span>
                                {include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.submissionPreparationChecklist"}
                            </h2>
                            {if $submissionChecklist|is_array}
                                <div style="color: var(--glass-text-muted); line-height: 1.7;">
                                    <p style="margin-bottom: 1rem; font-size: .875rem;">
                                        {translate key="about.submissionPreparationChecklist.description"}</p>
                                    <ul style="list-style: none; display: flex; flex-direction: column; gap: 1rem; padding: 0; margin: 0;">
                                        {foreach from=$submissionChecklist item=checkItem}
                                            <li
                                                style="display: flex; gap: 1rem; background: rgba(255,255,255,0.03); padding: 1rem; border-radius: .75rem; border: 1px solid var(--glass-border);">
                                                <svg width="20" height="20" viewBox="0 0 20 20" fill="none" aria-hidden="true"
                                                    style="flex-shrink: 0; color: var(--color-accent-light); margin-top: 2px;">
                                                    <rect width="20" height="20" rx="6" fill="currentColor" fill-opacity="0.1" />
                                                    <path d="M6 10l3 3 5-5" stroke="currentColor" stroke-width="2"
                                                        stroke-linecap="round" stroke-linejoin="round" />
                                                </svg>
                                                <span style="font-size: .9rem;">
                                                    {if $checkItem|is_array}
                                                        {$checkItem.content}
                                                    {else}
                                                        {$checkItem}
                                                    {/if}
                                                </span>
                                            </li>
                                        {/foreach}
                                    </ul>
                                </div>
                            {else}
                                <div class="article-content" style="color: var(--glass-text-muted); line-height: 1.7;">
                                    {$submissionChecklist}
                                </div>
                            {/if}
                        </div>
                    {/if}

                    {if isset($submissionChecklistAfterContent)}
                        <div class="glass-card" style="padding: 2rem; margin-bottom: 2rem;">
                            {$submissionChecklistAfterContent}
                        </div>
                    {/if}

                    {* 4. Copyright Notice *}
                    {if $copyrightNotice}
                        {assign var="stepNum" value=$stepNum+1}
                        <div class="glass-card" id="copyrightNotice" style="padding: 2rem; margin-bottom: 2rem;">
                            <h2 class="sidebar-title"
                                style="margin-bottom: 1.5rem; display: flex; align-items: center; gap: .75rem;">
                                <span
                                    style="background: var(--color-accent); width: 24px; height: 24px; border-radius: 6px; display: inline-flex; align-items: center; justify-content: center; color: white; font-size: .7rem; flex-shrink: 0;">{$stepNum}</span>
                                <span>{translate key="about.copyrightNotice"}</span>
                                {include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.copyrightNotice"}
                            </h2>
                            <div class="article-content" style="color: var(--glass-text-muted); font-size: .9rem; line-height: 1.7;">
                                {$copyrightNotice}
                            </div>
                        </div>
                    {/if}

                    {* 5. Privacy Statement *}
                    {if $privacyStatement}
                        {assign var="stepNum" value=$stepNum+1}
                        <div class="glass-card" id="privacyStatement" style="padding: 2rem;">
                            <h2 class="sidebar-title"
                                style="margin-bottom: 1.5rem; display: flex; align-items: center; gap: .75rem;">
                                <span
                                    style="background: var(--color-accent); width: 24px; height: 24px; border-radius: 6px; display: inline-flex; align-items: center; justify-content: center; color: white; font-size: .7rem; flex-shrink: 0;">{$stepNum}</span>
                                <span>{translate key="about.privacyStatement"}</span>
                                {include file="frontend/components/editLink.tpl" page="management" op="settings" path="website" anchor="setup/privacy" sectionTitleKey="about.privacyStatement"}
                            </h2>
                            <div class="article-content"
                                style="color: var(--glass-text-muted); font-size: .875rem; line-height: 1.7;">
                                {$privacyStatement}
                            </div>
                        </div>
                    {/if}
                </div>

                {* Sidebar: Quick stats/info *}
                {assign var="printIssn" value=$currentContext->getData('printIssn')}
                {assign var="onlineIssn" value=$currentContext->getData('onlineIssn')}
                {if $printIssn || $onlineIssn}
                    <aside class="article-sidebar">
                        <div class="glass-card" style="padding: 1.5rem;">
                            <h3 class="sidebar-title">{translate key="plugins.themes.glassTheme.journalInfo"}</h3>
                            <div style="margin-top: 1rem; display: flex; flex-direction: column; gap: .75rem;">
                                {if $printIssn}
                                    <div
                                        style="padding: .75rem; background: rgba(255,255,255,0.03); border-radius: .5rem; border: 1px solid var(--glass-border);">
                                        <div
                                            style="font-size: .7rem; color: var(--glass-text-subtle); text-transform: uppercase;">
                                            {translate key="journal.pIssn"}</div>
                                        <div style="font-size: .9rem; font-weight: 600;">
                                            {$printIssn|escape}</div>
                                    </div>
                                {/if}
                                {if $onlineIssn}
                                    <div
                                        style="padding: .75rem; background: rgba(255,255,255,0.03); border-radius: .5rem; border: 1px solid var(--glass-border);">
                                        <div
                                            style="font-size: .7rem; color: var(--glass-text-subtle); text-transform: uppercase;">
                                            {translate key="journal.eIssn"}</div>
                                        <div style="font-size: .9rem; font-weight: 600;">
                                            {$onlineIssn|escape}</div>
                                    </div>
                                {/if}
                            </div>
                        </div>
                    </aside>
                {/if}
            </div>
        </div>
    </section>

</main>

{include file="frontend/components/footer.tpl"}
