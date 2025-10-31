<meta charset="UTF-8" />
<meta name="renderer" content="webkit" />
<meta name="description" content="Updates and statistics" />
<meta name="apple-mobile-web-app-capable" content="yes" />
<meta name="format-detection" content="telephone=no,email=no" />
<meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1.0, maximum-scale=1.0, user-scalable=no" />
<meta http-equiv="X-UA-Compatible" content="IE=Edge,chrome=1" />
<meta http-equiv="Cache-Control" content="no-siteapp" />
{literal}
<script>
var ASSETS_BASES = [
    "{$metron['assets_url']}",
    "{$metron['assets_url2']}",
    "{$metron['assets_url3']}",
    "{$metron['assets_url4']}",
    "{$metron['assets_url5']}",
].filter(function(u){ return typeof u === 'string' && u.trim() !== ''; });
function __cssFallback(el){
    try{
        var bases = window.ASSETS_BASES || [];
        var idx = parseInt(el.getAttribute('data-base-idx')||'0',10) + 1;
        var rel = el.getAttribute('data-relpath')||'';
        if(idx < bases.length){
            el.setAttribute('data-base-idx', String(idx));
            el.href = bases[idx] + rel;
        }
    }catch(e){}
}
</script>
{/literal}
<link href="{$metron['assets_url']}/css/fonts.css?family=Poppins:300,400,500,600,700" rel="stylesheet" data-relpath="/css/fonts.css?family=Poppins:300,400,500,600,700" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
{if $theme_style === 'dark'}
    <link href="{$metron['assets_url']}/css/style/dark/plugins.dark.css" rel="stylesheet" type="text/css" data-relpath="/css/style/dark/plugins.dark.css" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
    <link href="{$metron['assets_url']}/css/style/dark/giatun.dark.css" rel="stylesheet" type="text/css" data-relpath="/css/style/dark/giatun.dark.css" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
    <link href="{$metron['assets_url']}/css/style/dark/style.dark.css" rel="stylesheet" type="text/css" data-relpath="/css/style/dark/style.dark.css" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
{else}
    <link href="{$metron['assets_url']}/css/style/white/plugins.white.css" rel="stylesheet" type="text/css" data-relpath="/css/style/white/plugins.white.css" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
    <link href="{$metron['assets_url']}/css/style/white/giatun.white.css" rel="stylesheet" type="text/css" data-relpath="/css/style/white/giatun.white.css" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
    <link href="{$metron['assets_url']}/css/style/white/style.white.css" rel="stylesheet" type="text/css" data-relpath="/css/style/white/style.white.css" data-base-idx="0" onerror="window.__cssFallback && __cssFallback(this)" />
{/if}
<link href="/assets/css/star.css" rel="stylesheet" type="text/css" />
<link href="/assets/css/overrides.css" rel="stylesheet" type="text/css" />
<script src="/assets/js/stars-canvas.js"></script>
<link href="/logo16.ico" rel="shortcut icon" />
</head>
<body id="kt_body" {if $theme_style !== 'dark'}style="background: linear-gradient(135deg,#113885,#3f3f7f 47%,#3f3f7f 53%,#113885);  background-size: 100% 5px, 100% 100%;"{/if} class="quick-panel-right demo-panel-right offcanvas-right header-fixed subheader-enabled page-loading">
<div id='stars'></div>
<div id='stars2'></div>
<div id='stars3'></div>
<div id="kt_header_mobile" class="header-mobile">
    <!--开始::手机端Logo
    <a href="/user">
        <img alt="Logo" src="logo-letter-1.png" class="logo-default max-h-30px" />
    </a>-->
    <h2 class="logo-default title-3d">{$config["appName"]}</h1>
        <!--结束::手机端Logo-->
        <div class="d-flex align-items-center">
            <button class="btn p-0 burger-icon burger-icon-left ml-4" id="kt_header_mobile_toggle">
                <span></span>
            </button>
            <button class="btn btn-icon btn-hover-transparent-white p-0 ml-3" id="kt_header_mobile_topbar_toggle">
                    <span class="svg-icon svg-icon-xl">
                        <svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="24px" height="24px" viewBox="0 0 24 24" version="1.1">
                            <g stroke="none" stroke-width="1" fill="none" fill-rule="evenodd">
                                <polygon points="0 0 24 0 24 24 0 24" />
                                <path d="M12,11 C9.790861,11 8,9.209139 8,7 C8,4.790861 9.790861,3 12,3 C14.209139,3 16,4.790861 16,7 C16,9.209139 14.209139,11 12,11 Z" fill="#000000" fill-rule="nonzero" opacity="0.3" />
                                <path d="M3.00065168,20.1992055 C3.38825852,15.4265159 7.26191235,13 11.9833413,13 C16.7712164,13 20.7048837,15.2931929 20.9979143,20.2 C21.0095879,20.3954741 20.9979143,21 20.2466999,21 C16.541124,21 11.0347247,21 3.72750223,21 C3.47671215,21 2.97953825,20.45918 3.00065168,20.1992055 Z" fill="#000000" fill-rule="nonzero" />
                            </g>
                        </svg>
                    </span>
            </button>
        </div>
</div>
