<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <title>{{ setting('site_title', 'global') }} - @stack('title')</title>
    <meta name="description" content="">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="{{ asset(setting('site_favicon', 'global')) }}" type="image/x-icon" />

    <!-- Inline minimal styles taken from the landing error HTML to keep the error page standalone and consistent -->
    <style>
        /* Google Fonts */
        @import url("https://fonts.googleapis.com/css2?family=Exo+2:ital,wght@0,100..900;1,100..900&display=swap");

        :root {
            --primary: #ff5463;
            --text-color: rgba(30, 29, 37, 0.6);
            --heading: #1e1d25;
            --white: #fff;
            --body-font: "Exo 2", sans-serif;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: var(--body-font);
            color: var(--text-color);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;
            background-repeat: no-repeat;
            background-size: cover;
            background-image: url("{{ themeAsset('images/bg-img/error-bg.png') }}");
            background-position: center;
        }

        h1,
        h2,
        h3,
        h4,
        h5,
        h6 {
            line-height: 1.3;
            word-break: break-word;
            color: var(--heading);
        }

        .error-container {
            max-width: 800px;
            padding: 20px;
            z-index: 1;
            position: relative;
        }

        .error-code {
            font-size: 160px;
            font-weight: 600;
            line-height: 1;
            margin-bottom: 16px;
            color: var(--heading);
        }

        .error-message {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 35px;
            color: var(--text-color);
        }

        .error-description {
            font-size: 16px;
            margin-bottom: 40px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.75;
            color: var(--text-color);
        }

        .error-image {
            margin-top: 50px;
        }

        .error-image img {
            height: 270px;
        }

        .primary-button {
            position: relative;
            display: inline-flex;
            height: 40px;
            padding: 10px 24px;
            justify-content: center;
            align-items: center;
            gap: 10px;
            border: none;
            border-radius: 40px;
            overflow: hidden;
            font-size: 14px;
            font-weight: 600;
            color: var(--white);
            background: var(--primary);
            cursor: pointer;
            text-decoration: none;
        }

        .primary-button::before {
            content: "";
            position: absolute;
            top: 0;
            inset-inline-start: -100%;
            width: 100%;
            height: 100%;
            background: #d43a48;
            transition: left .5s ease-in-out;
            z-index: 0;
        }

        .primary-button span {
            position: relative;
            z-index: 1;
        }

        .primary-button:hover::before {
            inset-inline-start: 0;
        }

        .primary-button:not(:hover)::before {
            inset-inline-start: -100%;
        }

        @media (max-width:768px) {
            .error-code {
                font-size: 120px;
            }

            .error-image {
                margin-top: 35px;
            }

            .error-message {
                font-size: 20px;
            }

            .error-description {
                font-size: 16px;
                padding: 0 20px;
            }
        }

        @media (max-width:480px) {
            .error-code {
                font-size: 100px;
            }

            .error-image img {
                height: 220px;
            }

            .error-message {
                font-size: 24px;
            }
        }
    </style>

    @stack('style')
</head>
@inject('response', 'Illuminate\Http\Response')

<body>
    <main>
        <div class="error-area">
            <div class="error-container" id="error-container">
                <div class="error-code" id="error-code">{{ $exception?->getStatusCode() ?? 503 }}</div>
                <h1 class="error-message" id="error-title">@stack('title', __('Oops! Page Not Found'))</h1>
                @hasSection('description')
                    <p class="error-description">@yield('description')</p>
                @endif

                <a href="{{ route('home') }}" class="apply-btn primary-button">
                    <span class="btn-text">{{ __('Back Home') }}</span>
                </a>

                <div class="error-image">
                    <img src="{{ themeAsset('images/bg-img/error-img.png') }}" alt="error image">
                </div>
            </div>
        </div>
    </main>
</body>

</html>
