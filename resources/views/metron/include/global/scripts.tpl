<script> var ThemeStyle = JSON.parse('{$style[$theme_style]['JavaScript']}'); </script>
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
    var ASSETS_URL = ASSETS_BASES[0];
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
        (document.head || document.body).appendChild(s);
    }
</script>
<script>__injectScript('/plugins/global/plugins.bundle.js');</script>
<script>__injectScript('/js/metron-plugin.js');</script>
<script>__injectScript('/js/scripts.js');</script>
<script>__injectScript('/js/metron.js');</script>

{if $metron['enable_cust'] === 'crisp' && $metron['crisp_id'] != ''}
    {include file='include/global/crisp.tpl'}
{elseif $metron['enable_cust'] === 'chatra' && $metron['chatra_id'] != ''}
    {include file='include/global/chatra.tpl'}
{/if}
