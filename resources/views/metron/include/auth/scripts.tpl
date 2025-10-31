                        <div class="p-5" id="auth-stf"></div>
                    </div>
                </div>
            </div>
        </div>
        <script>
            var loginConfig = {
                'base_url': "{$base_url}",
                'switch': {
                    'geetest': {if $geetest_html != null}true{else}false{/if},
                    'recaptcha': {if $recaptcha_sitekey != null}true{else}false{/if},
                    'turnstile': {if $turnstile_site_key != null}true{else}false{/if}
                },
                'telegram': {
                    bot: "{$telegram_bot}",
                    token: "{$login_token}",
                    number: "{$login_number}",
                },
                'register': {
                    'code': {if $config['register_mode'] == 'invite' && $metron['register_code'] === true}true{else}false{/if},
                },
            };
        </script>

        {if $geetest_html != null}
        <script src="//static.geetest.com/static/tools/gt.js"></script>
        <script>
            captcha = '';
            var handlerEmbed = function (captchaObj) {
                captchaObj.onSuccess(function () {
                    validate = captchaObj.getValidate();
                });
                captchaObj.appendTo(".embed-captcha");
                captcha = captchaObj;
            };
            initGeetest({
                gt: "{$geetest_html->gt}",
                challenge: "{$geetest_html->challenge}",
                product: "float",
                width: "100%",
                lang: 'zh-cn',
                offline: {if $geetest_html->success}0{else}1{/if}
            }, handlerEmbed);
        </script>
        {/if}

        {if $recaptcha_sitekey != null}
            <script src="https://recaptcha.net/recaptcha/api.js" async defer></script>
        {/if}

        {if $turnstile_site_key != null}
            <script src="https://challenges.cloudflare.com/turnstile/v0/api.js" defer></script>
        {/if}

        <script>
            var ASSETS_BASES = ["{$metron['assets_url']}"]
            {if isset($metron['assets_url2']) && $metron['assets_url2'] ne ''}
                .concat(["{$metron['assets_url2']}"])
            {/if}
            {if isset($metron['assets_url3']) && $metron['assets_url3'] ne ''}
                .concat(["{$metron['assets_url3']}"])
            {/if}
            {if isset($metron['assets_url4']) && $metron['assets_url4'] ne ''}
                .concat(["{$metron['assets_url4']}"])
            {/if}
            {if isset($metron['assets_url5']) && $metron['assets_url5'] ne ''}
                .concat(["{$metron['assets_url5']}"])
            {/if}
            ;
            function __jsFallback(el){
                try{
                    var bases = window.ASSETS_BASES || [];
                    var idx = parseInt(el.getAttribute('data-base-idx')||'0',10) + 1;
                    var rel = el.getAttribute('data-relpath')||'';
                    if(idx < bases.length){
                        el.setAttribute('data-base-idx', String(idx));
                        el.src = bases[idx] + rel;
                    }
                }catch(e){}
            }
            function __injectScript(rel){
                var s = document.createElement('script');
                s.src = ASSETS_BASES[0] + rel;
                s.setAttribute('data-relpath', rel);
                s.setAttribute('data-base-idx','0');
                s.onerror = function(){ __jsFallback(s); };
                document.currentScript.parentNode.insertBefore(s, document.currentScript);
            }
        </script>
        <script>__injectScript('/plugins/global/plugins.bundle.js');</script>
        <script>__injectScript('/js/metron-plugin.js');</script>
        <script>__injectScript('/js/scripts.js');</script>
        <script src="/theme/metron/js/auth.js?v=1.1.2"></script>

        {if $metron['enable_cust_auth'] === true}
        {if $metron['enable_cust'] === 'crisp' && $metron['crisp_id'] != ''}
        {include file='include/global/crisp.tpl'}
        {else if $metron['enable_cust'] === 'chatra' && $metron['chatra_id'] != ''}
        {include file='include/global/chatra.tpl'}
        {/if}
        {/if}
