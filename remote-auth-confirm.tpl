<div class="logincontainer">

    {include file="$template/includes/pageheader.tpl" title={lang key='remoteAuthn.confirmIdentityTitle'} desc={lang key='remoteAuthn.confirmIdentityIntro' displayName=$displayName}}

    {include file="$template/includes/flashmessage.tpl"}

    <form method="post" action="{$confirmAction}" class="login-form" role="form">
        <div class="form-group">
            <label for="inputEmail">{$LANG.clientareaemail}</label>
            <input type="email" name="email" class="form-control" id="inputEmail" value="{$identityEmail|escape}" autocomplete="off">
        </div>
        <div class="form-group">
            <label for="inputPassword">{$LANG.clientareapassword}</label>
            <input type="password" name="password" class="form-control" id="inputPassword" placeholder="{$LANG.clientareapassword}" autocomplete="off">
            <p class="help-block"><a href="{routePath('password-reset-begin')}">{lang key='forgotpw'}</a></p>
        </div>
        <div align="center">
            <input type="submit" class="btn btn-primary" value="{lang key='remoteAuthn.confirmButton'}" />
        </div>
    </form>

    {if $canContinueAsNew}
        <hr>

        <p class="text-center">{lang key='remoteAuthn.continueAsNewIntro' displayName=$displayName}</p>
        <form method="post" action="{$createAction}" role="form">
            {if $captcha->isEnabled()}
                <div class="text-center margin-bottom">
                    {include file="$template/includes/captcha.tpl"}
                </div>
            {/if}
            <div align="center">
                <input type="submit" class="btn btn-default{$captcha->getButtonClass($captchaForm)}" value="{lang key='remoteAuthn.continueAsNew'}" />
            </div>
        </form>
    {/if}

</div>
