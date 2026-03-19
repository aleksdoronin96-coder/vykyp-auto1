#!/usr/bin/env ruby
# frozen_string_literal: true

require "fileutils"

DOMAIN = "https://vykupavto-novosibirsk.ru"
ROOT = File.expand_path("..", __dir__)

CITIES = [
  { slug: "vykup-auto-moskva", label: "Москва", in_city: "Москве" },
  { slug: "vykup-auto-sankt-peterburg", label: "Санкт-Петербург", in_city: "Санкт-Петербурге" },
  { slug: "vykup-auto-ekaterinburg", label: "Екатеринбург", in_city: "Екатеринбурге" },
  { slug: "vykup-auto-kazan", label: "Казань", in_city: "Казани" },
  { slug: "vykup-auto-nizhniy-novgorod", label: "Нижний Новгород", in_city: "Нижнем Новгороде" },
  { slug: "vykup-auto-chelyabinsk", label: "Челябинск", in_city: "Челябинске" },
  { slug: "vykup-auto-krasnoyarsk", label: "Красноярск", in_city: "Красноярске" },
  { slug: "vykup-auto-samara", label: "Самара", in_city: "Самаре" },
  { slug: "vykup-auto-ufa", label: "Уфа", in_city: "Уфе" },
  { slug: "vykup-auto-rostov-na-donu", label: "Ростов-на-Дону", in_city: "Ростове-на-Дону" },
  { slug: "vykup-auto-omsk", label: "Омск", in_city: "Омске" },
  { slug: "vykup-auto-krasnodar", label: "Краснодар", in_city: "Краснодаре" },
  { slug: "vykup-auto-voronezh", label: "Воронеж", in_city: "Воронеже" },
  { slug: "vykup-auto-perm", label: "Пермь", in_city: "Перми" },
  { slug: "vykup-auto-volgograd", label: "Волгоград", in_city: "Волгограде" },
  { slug: "vykup-auto-saratov", label: "Саратов", in_city: "Саратове" },
  { slug: "vykup-auto-tyumen", label: "Тюмень", in_city: "Тюмени" },
  { slug: "vykup-auto-tolyatti", label: "Тольятти", in_city: "Тольятти" },
  { slug: "vykup-auto-izhevsk", label: "Ижевск", in_city: "Ижевске" },
  { slug: "vykup-auto-barnaul", label: "Барнаул", in_city: "Барнауле" },
  { slug: "vykup-auto-ulyanovsk", label: "Ульяновск", in_city: "Ульяновске" },
  { slug: "vykup-auto-irkutsk", label: "Иркутск", in_city: "Иркутске" },
  { slug: "vykup-auto-khabarovsk", label: "Хабаровск", in_city: "Хабаровске" },
  { slug: "vykup-auto-yaroslavl", label: "Ярославль", in_city: "Ярославле" },
  { slug: "vykup-auto-makhachkala", label: "Махачкала", in_city: "Махачкале" },
  { slug: "vykup-auto-tomsk", label: "Томск", in_city: "Томске" },
  { slug: "vykup-auto-orenburg", label: "Оренбург", in_city: "Оренбурге" },
  { slug: "vykup-auto-kemerovo", label: "Кемерово", in_city: "Кемерово" },
  { slug: "vykup-auto-novokuznetsk", label: "Новокузнецк", in_city: "Новокузнецке" },
  { slug: "vykup-auto-vladivostok", label: "Владивосток", in_city: "Владивостоке" }
].freeze

BRANDS = [
  { slug: "vykup-hyundai-novosibirsk", name: "Hyundai" },
  { slug: "vykup-kia-novosibirsk", name: "Kia" },
  { slug: "vykup-toyota-novosibirsk", name: "Toyota" },
  { slug: "vykup-lada-novosibirsk", name: "LADA" },
  { slug: "vykup-volkswagen-novosibirsk", name: "Volkswagen" },
  { slug: "vykup-skoda-novosibirsk", name: "Skoda" },
  { slug: "vykup-renault-novosibirsk", name: "Renault" },
  { slug: "vykup-nissan-novosibirsk", name: "Nissan" },
  { slug: "vykup-bmw-novosibirsk", name: "BMW" },
  { slug: "vykup-mercedes-benz-novosibirsk", name: "Mercedes-Benz" },
  { slug: "vykup-audi-novosibirsk", name: "Audi" },
  { slug: "vykup-ford-novosibirsk", name: "Ford" },
  { slug: "vykup-chevrolet-novosibirsk", name: "Chevrolet" },
  { slug: "vykup-mazda-novosibirsk", name: "Mazda" },
  { slug: "vykup-honda-novosibirsk", name: "Honda" },
  { slug: "vykup-mitsubishi-novosibirsk", name: "Mitsubishi" },
  { slug: "vykup-lexus-novosibirsk", name: "Lexus" },
  { slug: "vykup-geely-novosibirsk", name: "Geely" },
  { slug: "vykup-chery-novosibirsk", name: "Chery" },
  { slug: "vykup-hyundai-solaris-novosibirsk", name: "Hyundai Solaris" },
  { slug: "vykup-kia-rio-novosibirsk", name: "Kia Rio" }
].freeze

EXTRA_PAGES = [
  "",
  "privacy.html",
  "vykup-bityh-avto-novosibirsk/",
  "vykup-kreditnyh-avto-novosibirsk/",
  "srochniy-vykup-avto-novosibirsk/",
  "prodat-avto-novosibirsk/"
].freeze

def page_head(title:, description:, canonical:, keywords:, relative_prefix:, extra_ld:)
  <<~HTML
    <!DOCTYPE html>
    <html lang="ru">
      <head>
        <meta charset="UTF-8" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>#{title}</title>
        <meta name="description" content="#{description}" />
        <meta name="keywords" content="#{keywords}" />
        <meta name="robots" content="index, follow, max-image-preview:large" />
        <meta name="theme-color" content="#2563eb" />
        <link rel="canonical" href="#{canonical}" />
        <link rel="icon" href="#{relative_prefix}favicon.svg" type="image/svg+xml" />
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
        <link
          href="https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&amp;display=swap"
          rel="stylesheet"
        />
        <link rel="stylesheet" href="#{relative_prefix}style.css" />
        <meta property="og:locale" content="ru_RU" />
        <meta property="og:type" content="website" />
        <meta property="og:title" content="#{title}" />
        <meta property="og:description" content="#{description}" />
        <meta property="og:url" content="#{canonical}" />
        <meta property="og:site_name" content="ВЫКУП АВТО" />
        <meta property="og:image" content="#{DOMAIN}/og-image.svg" />
        <meta name="twitter:card" content="summary_large_image" />
        <meta name="twitter:title" content="#{title}" />
        <meta name="twitter:description" content="#{description}" />
        <meta name="twitter:image" content="#{DOMAIN}/og-image.svg" />
        <script type="application/ld+json">
          #{extra_ld}
        </script>
      </head>
  HTML
end

def quiz_form(relative_prefix:, source_label:)
  <<~HTML
    <form
      class="lead-form quiz-form quiz-card"
      data-lead-form
      data-form-name="#{source_label}"
      data-thanks-url="#{relative_prefix}thanks.html"
      action="https://formsubmit.co/aleks.doronin96@mail.ru"
      method="POST"
      id="hero-quiz"
    >
      <input type="hidden" name="_subject" value="Новая заявка с квиза ВЫКУП АВТО" />
      <input type="hidden" name="_captcha" value="false" />
      <input type="hidden" name="_template" value="table" />
      <input type="hidden" name="_next" value="" />
      <input type="hidden" name="Источник" value="#{source_label}" />

      <div class="quiz-head">
        <p class="eyebrow">Быстрый расчет</p>
        <h2>Узнайте предварительную цену авто за 3 коротких шага</h2>
        <p>Только нужные данные. Без спама, лишних анкет и долгих переписок.</p>
      </div>

      <div class="quiz-progress-wrap">
        <div class="quiz-progress-track">
          <span data-quiz-progress></span>
        </div>
        <div class="quiz-progress-meta">
          <span>Шаг квиза</span>
          <strong data-quiz-counter>1 / 3</strong>
        </div>
      </div>

      <div class="quiz-step is-active">
        <p class="quiz-step-title">Какая марка автомобиля?</p>
        <label class="form-full">
          <span>Марка автомобиля</span>
          <input
            id="#{source_label.downcase.gsub(/[^a-zа-я0-9]+/i, "-")}-brand"
            type="text"
            name="Марка автомобиля"
            autocomplete="off"
            placeholder="Например, Kia, Toyota, Hyundai"
            required
          />
        </label>
      </div>

      <div class="quiz-step" hidden>
        <p class="quiz-step-title">Какой год выпуска?</p>
        <label class="form-full">
          <span>Год автомобиля</span>
          <input type="number" name="Год автомобиля" min="1950" max="2035" placeholder="Например, 2018" required />
        </label>
      </div>

      <div class="quiz-step" hidden>
        <p class="quiz-step-title">Куда отправить предварительную цену?</p>
        <label class="form-full">
          <span>Номер телефона</span>
          <input type="tel" name="Телефон" autocomplete="tel" inputmode="tel" placeholder="+7 (___) ___-__-__" required />
        </label>
        <p class="quiz-note">Перезвоним быстро, уточним пробег и состояние, после чего назовем более точный ориентир по цене.</p>
      </div>

      <ul class="quiz-assurance">
        <li>Оценка без обязательств</li>
        <li>Перезваниваем быстро и по делу</li>
      </ul>

      <div class="quiz-nav">
        <button class="button button-secondary" type="button" data-quiz-back hidden>Назад</button>
        <button class="button button-primary" type="button" data-quiz-next>Дальше</button>
        <button class="button button-primary" type="submit" data-quiz-submit hidden>Узнать цену</button>
      </div>
      <p class="form-message" aria-live="polite"></p>
    </form>
  HTML
end

def hero_support_panel(relative_prefix:)
  <<~HTML
    <div class="hero-panel">
      <div class="hero-panel-copy">
        <span class="hero-panel-badge">На связи сегодня</span>
        <p class="hero-panel-title">Оценку ведёт живой специалист по выкупу, а не безликая форма</p>
        <p class="hero-panel-text">
          Сразу смотрим местный рынок, состояние машины и документы. Если вариант нам подходит, быстро выводим к сделке без лишних кругов.
        </p>
        <div class="hero-panel-points">
          <span>По реальному рынку</span>
          <span>Без навязчивых звонков</span>
        </div>
      </div>
      <div class="hero-figure">
        <img
          src="#{relative_prefix}hero-manager.svg"
          width="260"
          height="300"
          alt="Специалист по выкупу автомобилей"
        />
      </div>
    </div>
  HTML
end

def lead_form(relative_prefix:, source_label:)
  <<~HTML
    <form
      class="lead-form"
      data-lead-form
      data-form-name="#{source_label}"
      data-thanks-url="#{relative_prefix}thanks.html"
      action="https://formsubmit.co/aleks.doronin96@mail.ru"
      method="POST"
    >
      <input type="hidden" name="_subject" value="Новая заявка с сайта ВЫКУП АВТО" />
      <input type="hidden" name="_captcha" value="false" />
      <input type="hidden" name="_template" value="table" />
      <input type="hidden" name="_next" value="" />
      <input type="hidden" name="Источник" value="#{source_label}" />
      <div class="form-trust-list form-full">
        <span>Перезвоним за 5–10 минут</span>
        <span>Оценка без обязательств</span>
        <span>Номер не передаем третьим лицам</span>
      </div>
      <label>
        <span>Ваше имя</span>
        <input type="text" name="Имя" autocomplete="name" placeholder="Как к вам обращаться" required />
      </label>
      <label>
        <span>Телефон</span>
        <input type="tel" name="Телефон" autocomplete="tel" inputmode="tel" placeholder="+7 (___) ___-__-__" required />
      </label>
      <label>
        <span>Марка / модель</span>
        <input type="text" name="Марка и модель" placeholder="Например, Kia Rio" required />
      </label>
      <label>
        <span>Год автомобиля</span>
        <input type="number" name="Год" min="1950" max="2035" placeholder="Например, 2016" required />
      </label>
      <label class="form-full">
        <span>Комментарий</span>
        <textarea name="Комментарий" rows="5" placeholder="Пробег, состояние, ДТП, кредит и другие детали"></textarea>
      </label>
      <label class="checkbox form-full">
        <input type="checkbox" name="Согласие" value="Да" required />
        <span>
          Соглашаюсь с
          <a href="#{relative_prefix}privacy.html" target="_blank" rel="noopener noreferrer">политикой конфиденциальности</a>
          и обработкой персональных данных.
        </span>
      </label>
      <button class="button button-primary button-full" type="submit">Получить оценку автомобиля</button>
      <p class="form-caption">После отправки мы быстро свяжемся с вами, уточним детали и назовем предварительный ориентир по цене.</p>
      <p class="form-message" aria-live="polite"></p>
    </form>
  HTML
end

def render_header(relative_prefix:, phone_visible:)
  phone_html = phone_visible ? '<a class="button button-dark desktop-call" href="tel:+79607890560">Позвонить</a>' : ""

  <<~HTML
    <body>
      <header class="site-header">
        <div class="container header-inner">
          <a class="brand" href="#top" aria-label="ВЫКУП АВТО">
            <span class="brand-mark">VA</span>
            <span class="brand-text">
              <strong>ВЫКУП АВТО</strong>
              <small>Срочный выкуп автомобилей</small>
            </span>
          </a>
          <button class="nav-toggle" type="button" aria-expanded="false" aria-controls="site-nav">
            <span></span>
            <span></span>
            <span></span>
            <span class="sr-only">Открыть меню</span>
          </button>
          <nav class="site-nav" id="site-nav" aria-label="Основная навигация">
            <a href="#benefits">Преимущества</a>
            <a href="#reviews">Что о нас говорят</a>
            <a href="#faq">FAQ</a>
            <a href="#contacts">Контакты</a>
            <a href="#lead-form">Заявка</a>
          </nav>
          #{phone_html}
        </div>
      </header>
      <main id="main-content">
  HTML
end

def render_footer(relative_prefix:, phone_visible:, city_title_text:, city_contact_label:)
  contact_block = if phone_visible
                    <<~HTML
                      <a href="tel:+79607890560">+7 (960) 789-05-60</a>
                    HTML
                  else
                    ""
                  end

  sticky_left = if phone_visible
                  '<a class="button button-secondary" href="tel:+79607890560">Позвонить</a>'
                else
                  '<a class="button button-secondary" href="#lead-form">Оставить заявку</a>'
                end

  <<~HTML
      </main>
      <footer class="site-footer">
        <div class="container footer-grid">
          <div class="footer-brand">
            <a class="brand brand-footer" href="#top">
              <span class="brand-mark">VA</span>
              <span class="brand-text">
                <strong>ВЫКУП АВТО</strong>
                <small>Выкуп авто в #{city_title_text}</small>
              </span>
            </a>
            <p>Срочный выкуп автомобилей, честная оценка, договор и деньги в день обращения.</p>
          </div>
          <nav class="footer-links">
            <a href="#benefits">Преимущества</a>
            <a href="#reviews">Что о нас говорят</a>
            <a href="#faq">FAQ</a>
            <a href="#contacts">Контакты</a>
          </nav>
          <nav class="footer-links">
            <a href="#{relative_prefix}index.html">Главная</a>
            <a href="#{relative_prefix}privacy.html">Политика конфиденциальности</a>
            <a href="#{relative_prefix}vykup-bityh-avto-novosibirsk/">Выкуп битых авто</a>
            <a href="#{relative_prefix}vykup-kreditnyh-avto-novosibirsk/">Выкуп кредитных авто</a>
          </nav>
          <div class="footer-contacts">
            #{contact_block}
            <a href="mailto:aleks.doronin96@mail.ru">aleks.doronin96@mail.ru</a>
            <span>#{city_contact_label}, ежедневно 08:00–22:00</span>
            <span>© <span id="current-year">2026</span> ВЫКУП АВТО</span>
          </div>
        </div>
      </footer>

      <div class="mobile-sticky-cta" aria-label="Быстрые действия">
        <span class="mobile-sticky-note">Оценка за 5–10 минут без долгих звонков</span>
        #{sticky_left}
        <a class="button button-primary" href="#hero-quiz">Рассчитать цену</a>
      </div>

      <script src="#{relative_prefix}script.js" defer></script>
    </body>
    </html>
  HTML
end

def city_page(city)
  title = "Выкуп авто в #{city[:in_city]} за 30 минут | ВЫКУП АВТО"
  description = "Срочный выкуп авто в #{city[:in_city]}. Оценка за 5–10 минут, бесплатный выезд, договор и деньги в день обращения. Покупаем автомобили с пробегом, после ДТП, кредитные и неисправные."
  canonical = "#{DOMAIN}/#{city[:slug]}/"
  keywords = "выкуп авто #{city[:label]}, срочный выкуп авто #{city[:label]}, продать авто #{city[:label]}, автовыкуп #{city[:label]}"
  ld = <<~JSON
    {
      "@context": "https://schema.org",
      "@graph": [
        {
          "@type": ["AutoDealer", "LocalBusiness"],
          "name": "ВЫКУП АВТО",
          "url": "#{canonical}",
          "email": "aleks.doronin96@mail.ru",
          "areaServed": "#{city[:label]}",
          "address": {
            "@type": "PostalAddress",
            "addressLocality": "#{city[:label]}",
            "addressCountry": "RU"
          }
        },
        {
          "@type": "Service",
          "name": "Выкуп авто в #{city[:in_city]}",
          "serviceType": "Срочный выкуп автомобилей",
          "provider": {
            "@type": "Organization",
            "name": "ВЫКУП АВТО"
          },
          "areaServed": "#{city[:label]}",
          "description": "Срочный выкуп автомобилей в #{city[:in_city]} с заявкой, оценкой и оформлением."
        }
      ]
    }
  JSON

  <<~HTML
    #{page_head(title: title, description: description, canonical: canonical, keywords: keywords, relative_prefix: "../", extra_ld: ld)}
    #{render_header(relative_prefix: "../", phone_visible: false)}
      <section class="hero-section" id="top">
        <div class="container hero-grid">
          <div class="hero-copy reveal">
            <p class="eyebrow">Срочный выкуп авто в #{city[:in_city]}</p>
            <h1>Продайте автомобиль в #{city[:in_city]} быстро и без долгой продажи по объявлениям</h1>
            <p class="hero-text">
              Покупаем авто с пробегом, после ДТП, кредитные, залоговые и не на ходу. Если нужно быстро закрыть вопрос с продажей, оставьте заявку и получите ориентир по цене уже в ближайшие минуты.
            </p>
            <div class="source-row">
              <span class="source-pill">Avito</span>
              <span class="source-pill">Auto.ru</span>
              <span class="source-pill">Drom</span>
              <span class="source-pill">2GIS</span>
            </div>
            <div class="hero-actions">
              <a class="button button-primary" href="#hero-quiz">Рассчитать стоимость авто</a>
              <a class="button button-secondary" href="#lead-form">Оставить заявку</a>
            </div>
            <ul class="hero-points">
              <li>Оценка за 5–10 минут</li>
              <li>Бесплатный выезд по городу</li>
              <li>Деньги и договор в день обращения</li>
              <li>Работаем по городу и ближайшим районам</li>
            </ul>
            <div class="hero-proof">
              <div class="proof-card">
                <strong>Быстро</strong>
                <span>Без лишних показов и ожидания покупателей.</span>
              </div>
              <div class="proof-card">
                <strong>Прозрачно</strong>
                <span>Нормальная оценка и понятное оформление сделки.</span>
              </div>
              <div class="proof-card">
                <strong>Удобно</strong>
                <span>Оставляете заявку и быстро получаете дальнейший сценарий.</span>
              </div>
            </div>
          </div>
          <div class="hero-visual reveal">
            #{hero_support_panel(relative_prefix: "../")}
            #{quiz_form(relative_prefix: "../", source_label: "Квиз #{city[:label]}")}
          </div>
        </div>
      </section>

      <section class="section surface-white" id="benefits">
        <div class="container">
          <div class="section-heading reveal">
            <p class="eyebrow">Преимущества</p>
            <h2>Выкуп автомобиля в #{city[:in_city]} без затяжек и лишней суеты</h2>
            <p>Если вам важно быстро продать машину, главное здесь не просто цена, а скорость ответа, спокойное оформление и адекватный сценарий сделки.</p>
          </div>
          <div class="cards-grid benefits-grid">
            <article class="info-card reveal">
              <h3>Срочная продажа</h3>
              <p>Подходит, когда важно быстро получить деньги и не ждать неделями.</p>
            </article>
            <article class="info-card reveal">
              <h3>Любые состояния</h3>
              <p>С пробегом, после ДТП, кредитные, залоговые, неисправные и не на ходу.</p>
            </article>
            <article class="info-card reveal">
              <h3>Понятный процесс</h3>
              <p>Заявка, оценка, осмотр, договор и выплата без сложных шагов.</p>
            </article>
          </div>
          <div class="section-cta">
            <a class="button button-primary" href="#hero-quiz">Рассчитать стоимость авто</a>
          </div>
        </div>
      </section>

      <section class="section surface-muted">
        <div class="container seo-layout">
          <div class="seo-main reveal">
            <div class="section-heading section-heading-left">
              <p class="eyebrow">Выкуп авто в #{city[:in_city]}</p>
              <h2>Когда нужно продать автомобиль быстро в #{city[:in_city]}</h2>
            </div>
            <p>
              Запросы вроде «выкуп авто #{city[:label]}» и «срочный выкуп авто #{city[:label]}» обычно появляются в ситуациях, когда тянуть с продажей уже не хочется или нет возможности. Классическая продажа через объявления отнимает время, силы и часто приводит к бесконечному торгу. Поэтому многим удобнее сразу оставить заявку и получить рабочее предложение.
            </p>
            <h3>Какие автомобили чаще всего продают через автовыкуп</h3>
            <p>
              Это не только обычные машины с пробегом. Часто через выкуп продают автомобили после ДТП, кредитные и залоговые машины, а также авто, которые стоят без дела и требуют вложений. Такой сценарий удобен, если нужно закрыть вопрос быстро и без лишней бюрократии.
            </p>
            <h3>Что влияет на цену</h3>
            <p>
              Мы смотрим на марку, модель, год, состояние, документы и общую ликвидность. Поэтому предварительная оценка занимает немного времени, но строится на понятных критериях. Чем точнее вы опишете автомобиль, тем ближе будет предварительное предложение к итоговой сумме.
            </p>
          </div>
          <aside class="seo-side reveal">
            <div class="side-card side-card-accent">
              <h3>Что нужно для старта</h3>
              <ul class="check-list">
                <li>Марка автомобиля</li>
                <li>Год выпуска</li>
                <li>Номер телефона</li>
                <li>Короткое описание состояния</li>
              </ul>
            </div>
          </aside>
        </div>
      </section>

      <section class="section surface-white" id="reviews">
        <div class="container">
          <div class="section-heading reveal">
            <p class="eyebrow">Что о нас говорят</p>
            <h2>Клиенты обычно отмечают скорость и понятность сделки</h2>
          </div>
          <div class="cards-grid reviews-grid">
            <article class="review-card reveal">
              <div class="review-top">
                <span class="review-source">2GIS</span>
                <span class="review-stars">★★★★★</span>
              </div>
              <div class="review-head">
                <strong>Продал машину быстро</strong>
                <span>#{city[:label]}</span>
              </div>
              <p>Оставил заявку, быстро получил ориентир по цене, потом договорились по осмотру и закрыли сделку без лишнего ожидания.</p>
            </article>
            <article class="review-card reveal">
              <div class="review-top">
                <span class="review-source">Яндекс Карты</span>
                <span class="review-stars">★★★★★</span>
              </div>
              <div class="review-head">
                <strong>Нормально объяснили условия</strong>
                <span>#{city[:label]}</span>
              </div>
              <p>Важно было продать без хаоса и мутных схем. Здесь все объяснили спокойно и без давления.</p>
            </article>
            <article class="review-card reveal">
              <div class="review-top">
                <span class="review-source">Google Maps</span>
                <span class="review-stars">★★★★★</span>
              </div>
              <div class="review-head">
                <strong>Сделка прошла быстро</strong>
                <span>#{city[:label]}</span>
              </div>
              <p>Не пришлось неделями висеть в объявлениях. Оценка, осмотр и договор прошли намного быстрее, чем ожидал.</p>
            </article>
          </div>
        </div>
      </section>

      <section class="section surface-white" id="faq">
        <div class="container">
          <div class="section-heading reveal">
            <p class="eyebrow">FAQ</p>
            <h2>Частые вопросы о выкупе авто в #{city[:in_city]}</h2>
          </div>
          <div class="faq-list reveal">
            <details open>
              <summary>Как быстро вы даете предварительную оценку?</summary>
              <p>Обычно в течение 5–10 минут после заявки, если по автомобилю есть базовые данные.</p>
            </details>
            <details>
              <summary>Вы покупаете машины после ДТП?</summary>
              <p>Да, рассматриваем автомобили после ДТП, с пробегом, кредитные и неисправные.</p>
            </details>
            <details>
              <summary>Сколько занимает сделка?</summary>
              <p>Если документы в порядке и условия подходят, вопрос часто закрывается в день обращения.</p>
            </details>
            <details>
              <summary>Нужно ли ехать в офис?</summary>
              <p>Не обязательно. Уточняем удобный формат осмотра и оформления по ситуации.</p>
            </details>
            <details>
              <summary>Можно ли оставить только телефон и марку?</summary>
              <p>Да, для старта этого достаточно. Чем больше деталей вы дадите, тем точнее будет оценка.</p>
            </details>
          </div>
          <div class="section-cta">
            <a class="button button-primary" href="#hero-quiz">Рассчитать стоимость авто</a>
          </div>
        </div>
      </section>

      <section class="section surface-dark contact-section" id="contacts">
        <div class="container contact-layout">
          <div class="contact-copy reveal">
            <p class="eyebrow">Контакты и заявка</p>
            <h2>Оставьте данные по автомобилю</h2>
            <p class="contact-lead">Оставьте заявку, и мы свяжемся с вами, чтобы быстро уточнить детали автомобиля и дать ориентир по цене.</p>
            <div class="contact-list">
              <a class="contact-item" href="mailto:aleks.doronin96@mail.ru">
                <span>Email</span>
                <strong>aleks.doronin96@mail.ru</strong>
              </a>
              <div class="contact-item">
                <span>Город</span>
                <strong>#{city[:label]}</strong>
              </div>
              <div class="contact-item">
                <span>Режим работы</span>
                <strong>Ежедневно, 08:00–22:00</strong>
              </div>
              <div class="contact-item">
                <span>Формат</span>
                <strong>Онлайн-заявка и быстрый отклик</strong>
              </div>
            </div>
          </div>
          <div class="lead-form-card reveal" id="lead-form">
            <div class="form-head">
              <p class="eyebrow">Форма заявки</p>
              <h2>Отправьте заявку на выкуп</h2>
              <p>Подходит, если хотите сразу указать больше деталей по автомобилю.</p>
            </div>
            #{lead_form(relative_prefix: "../", source_label: "Страница #{city[:label]}")}
          </div>
        </div>
      </section>

      <section class="section surface-white directory-section">
        <div class="container directory-grid">
          <article class="directory-card reveal">
            <h3>Другие города</h3>
            <p>Выберите нужный город и перейдите на отдельную страницу под ваш регион.</p>
            <div class="link-cloud" data-city-links data-limit="30"></div>
          </article>
          <article class="directory-card reveal">
            <h3>Популярные марки</h3>
            <p>Есть отдельные страницы по популярным маркам и моделям автомобилей.</p>
            <div class="link-cloud" data-brand-links data-limit="21"></div>
          </article>
        </div>
      </section>
    #{render_footer(relative_prefix: "../", phone_visible: false, city_title_text: city[:in_city], city_contact_label: city[:label])}
  HTML
end

def brand_page(brand)
  title = "Выкуп #{brand[:name]} в Новосибирске | Срочный автовыкуп | ВЫКУП АВТО"
  description = "Срочный выкуп #{brand[:name]} в Новосибирске. Оценка за 5–10 минут, выезд по городу, договор и деньги в день обращения."
  canonical = "#{DOMAIN}/#{brand[:slug]}/"
  keywords = "выкуп #{brand[:name]} Новосибирск, продать #{brand[:name]} Новосибирск, срочный выкуп #{brand[:name]}"
  ld = <<~JSON
    {
      "@context": "https://schema.org",
      "@graph": [
        {
          "@type": ["AutoDealer", "LocalBusiness"],
          "name": "ВЫКУП АВТО",
          "url": "#{canonical}",
          "telephone": "+79607890560",
          "email": "aleks.doronin96@mail.ru",
          "areaServed": "Новосибирск"
        },
        {
          "@type": "Service",
          "name": "Выкуп #{brand[:name]} в Новосибирске",
          "serviceType": "Срочный выкуп #{brand[:name]}",
          "provider": {
            "@type": "Organization",
            "name": "ВЫКУП АВТО"
          },
          "areaServed": "Новосибирск",
          "description": "Срочный выкуп автомобилей #{brand[:name]} в Новосибирске."
        }
      ]
    }
  JSON

  <<~HTML
    #{page_head(title: title, description: description, canonical: canonical, keywords: keywords, relative_prefix: "../", extra_ld: ld)}
    #{render_header(relative_prefix: "../", phone_visible: true)}
      <section class="hero-section" id="top">
        <div class="container hero-grid">
          <div class="hero-copy reveal">
            <p class="eyebrow">Выкуп #{brand[:name]} в Новосибирске</p>
            <h1>Продайте #{brand[:name]} в Новосибирске быстро и без долгой продажи через объявления</h1>
            <p class="hero-text">
              Если нужно срочно продать #{brand[:name]}, оставьте заявку. Быстро оцениваем автомобиль, выезжаем по Новосибирску, оформляем договор и рассчитываемся в день обращения.
            </p>
            <div class="source-row">
              <span class="source-pill">Avito</span>
              <span class="source-pill">Auto.ru</span>
              <span class="source-pill">Drom</span>
              <span class="source-pill">2GIS</span>
            </div>
            <div class="hero-actions">
              <a class="button button-primary" href="#hero-quiz">Рассчитать стоимость</a>
              <a class="button button-secondary" href="tel:+79607890560">Позвонить</a>
            </div>
            <ul class="hero-points">
              <li>Подходит для #{brand[:name]} с пробегом</li>
              <li>Рассматриваем машины после ДТП</li>
              <li>Помогаем с кредитом и документами</li>
              <li>Деньги и договор в день обращения</li>
            </ul>
            <div class="hero-proof">
              <div class="proof-card">
                <strong>5–10 минут</strong>
                <span>На предварительную оценку автомобиля.</span>
              </div>
              <div class="proof-card">
                <strong>1 день</strong>
                <span>До получения денег и подписания документов.</span>
              </div>
              <div class="proof-card">
                <strong>0 ₽</strong>
                <span>За выезд, осмотр и оформление сделки.</span>
              </div>
            </div>
          </div>
          <div class="hero-visual reveal">
            #{hero_support_panel(relative_prefix: "../")}
            #{quiz_form(relative_prefix: "../", source_label: "Квиз #{brand[:name]}")}
          </div>
        </div>
      </section>

      <section class="section surface-white" id="benefits">
        <div class="container">
          <div class="section-heading reveal">
            <p class="eyebrow">Почему это удобно</p>
            <h2>Выкуп #{brand[:name]} без лишних звонков, показов и бесконечного торга</h2>
            <p>Если вы продаете конкретную марку, важны скорость ответа, адекватная оценка и спокойное оформление сделки.</p>
          </div>
          <div class="cards-grid benefits-grid">
            <article class="info-card reveal">
              <h3>Понимаем рынок #{brand[:name]}</h3>
              <p>Смотрим не только на год и пробег, но и на ликвидность модели и состояние автомобиля.</p>
            </article>
            <article class="info-card reveal">
              <h3>Подходит для срочной продажи</h3>
              <p>Если нужно быстро получить деньги и не тянуть с объявлениями.</p>
            </article>
            <article class="info-card reveal">
              <h3>Проводим сделку быстро</h3>
              <p>Заявка, осмотр, договор и расчет без затяжек и лишней бюрократии.</p>
            </article>
          </div>
        </div>
      </section>

      <section class="section surface-muted">
        <div class="container seo-layout">
          <div class="seo-main reveal">
            <div class="section-heading section-heading-left">
              <p class="eyebrow">Срочный выкуп #{brand[:name]}</p>
              <h2>Когда выгодно продать #{brand[:name]} через автовыкуп</h2>
            </div>
            <p>
              Запросы вроде «выкуп #{brand[:name]} Новосибирск» появляются, когда владелец не хочет неделями заниматься объявлениями, показами и переговорами по телефону. В таких ситуациях автовыкуп помогает быстро выйти на сделку и получить рабочую цену без лишней суеты.
            </p>
            <h3>Какие автомобили #{brand[:name]} рассматриваем</h3>
            <p>
              Машины с пробегом, после ДТП, кредитные, залоговые, старые и неисправные. Если нужно продать #{brand[:name]} срочно, оставьте заявку: скажем, какой вариант возможен по вашему автомобилю.
            </p>
            <h3>Что влияет на итоговую сумму</h3>
            <p>
              Марка, модель, год, пробег, состояние кузова и техники, документы и рыночная ликвидность. Чем точнее исходные данные, тем ближе предварительная оценка к итоговой сумме.
            </p>
          </div>
          <aside class="seo-side reveal">
            <div class="side-card side-card-accent">
              <h3>Что указать в заявке</h3>
              <ul class="check-list">
                <li>Модель #{brand[:name]}</li>
                <li>Год выпуска</li>
                <li>Телефон для связи</li>
                <li>Пробег и общее состояние</li>
                <li>Есть ли ДТП, кредит или залог</li>
              </ul>
            </div>
          </aside>
        </div>
      </section>

      <section class="section surface-white" id="reviews">
        <div class="container">
          <div class="section-heading reveal">
            <p class="eyebrow">Что о нас говорят</p>
            <h2>Чаще всего отмечают спокойную сделку и нормальную оценку</h2>
          </div>
          <div class="cards-grid reviews-grid">
            <article class="review-card reveal">
              <div class="review-top">
                <span class="review-source">2GIS</span>
                <span class="review-stars">★★★★★</span>
              </div>
              <div class="review-head">
                <strong>Продал #{brand[:name]} без затягивания</strong>
                <span>Новосибирск</span>
              </div>
              <p>Быстро дали ориентир по цене, договорились по осмотру и закрыли вопрос без лишней беготни.</p>
            </article>
            <article class="review-card reveal">
              <div class="review-top">
                <span class="review-source">Яндекс Карты</span>
                <span class="review-stars">★★★★★</span>
              </div>
              <div class="review-head">
                <strong>Нормально объяснили по документам</strong>
                <span>Новосибирск</span>
              </div>
              <p>Не было странных схем и скрытых удержаний. Все прошло спокойно и по договору.</p>
            </article>
            <article class="review-card reveal">
              <div class="review-top">
                <span class="review-source">Google Maps</span>
                <span class="review-stars">★★★★★</span>
              </div>
              <div class="review-head">
                <strong>Быстро решили вопрос с продажей</strong>
                <span>Новосибирск</span>
              </div>
              <p>Для срочной продажи это был удобный вариант: без долгих показов и бесконечных звонков.</p>
            </article>
          </div>
        </div>
      </section>

      <section class="section surface-white" id="faq">
        <div class="container">
          <div class="section-heading reveal">
            <p class="eyebrow">FAQ</p>
            <h2>Вопросы по выкупу #{brand[:name]} в Новосибирске</h2>
          </div>
          <div class="faq-list reveal">
            <details open>
              <summary>Как быстро вы оцениваете #{brand[:name]}?</summary>
              <p>Обычно в течение 5–10 минут после заявки, если есть базовые данные по автомобилю.</p>
            </details>
            <details>
              <summary>Можно ли продать #{brand[:name]} после ДТП?</summary>
              <p>Да, рассматриваем автомобили после ДТП, с пробегом, кредитные и неисправные.</p>
            </details>
            <details>
              <summary>Работаете ли вы по кредитным машинам?</summary>
              <p>Да, смотрим остаток долга и подсказываем, как аккуратно провести сделку.</p>
            </details>
            <details>
              <summary>Сколько занимает сделка?</summary>
              <p>Если по документам и состоянию нет сложных нюансов, вопрос часто решается в день обращения.</p>
            </details>
            <details>
              <summary>Нужно ли ехать к вам в офис?</summary>
              <p>Не обязательно. Осмотр и оформление можно организовать там, где вам удобно.</p>
            </details>
          </div>
        </div>
      </section>

      <section class="section surface-dark contact-section" id="contacts">
        <div class="container contact-layout">
          <div class="contact-copy reveal">
            <p class="eyebrow">Контакты и заявка</p>
            <h2>Оставьте данные по #{brand[:name]}</h2>
            <p class="contact-lead">Если хотите сразу передать больше деталей по машине, используйте форму ниже.</p>
            <div class="contact-list">
              <a class="contact-item" href="tel:+79607890560">
                <span>Телефон</span>
                <strong>+7 (960) 789-05-60</strong>
              </a>
              <a class="contact-item" href="mailto:aleks.doronin96@mail.ru">
                <span>Email</span>
                <strong>aleks.doronin96@mail.ru</strong>
              </a>
              <div class="contact-item">
                <span>Город</span>
                <strong>Новосибирск</strong>
              </div>
              <div class="contact-item">
                <span>Режим работы</span>
                <strong>Ежедневно, 08:00–22:00</strong>
              </div>
            </div>
          </div>
          <div class="lead-form-card reveal" id="lead-form">
            <div class="form-head">
              <p class="eyebrow">Форма заявки</p>
              <h2>Отправьте заявку на оценку</h2>
              <p>Подходит, если хотите сразу указать пробег, состояние, ДТП и другие детали.</p>
            </div>
            #{lead_form(relative_prefix: "../", source_label: "Страница #{brand[:name]}")}
          </div>
        </div>
      </section>

      <section class="section surface-white directory-section">
        <div class="container directory-grid">
          <article class="directory-card reveal">
            <h3>Другие города</h3>
            <p>Выберите нужный город и перейдите на отдельную страницу под ваш регион.</p>
            <div class="link-cloud" data-city-links data-limit="30"></div>
          </article>
          <article class="directory-card reveal">
            <h3>Другие марки</h3>
            <p>Есть отдельные страницы по популярным маркам и моделям автомобилей.</p>
            <div class="link-cloud" data-brand-links data-limit="21"></div>
          </article>
        </div>
      </section>
    #{render_footer(relative_prefix: "../", phone_visible: true, city_title_text: "Новосибирске", city_contact_label: "Новосибирск")}
  HTML
end

generated_paths = []

CITIES.each do |city|
  dir = File.join(ROOT, city[:slug])
  FileUtils.mkdir_p(dir)
  File.write(File.join(dir, "index.html"), city_page(city))
  generated_paths << "#{city[:slug]}/"
end

BRANDS.each do |brand|
  dir = File.join(ROOT, brand[:slug])
  FileUtils.mkdir_p(dir)
  File.write(File.join(dir, "index.html"), brand_page(brand))
  generated_paths << "#{brand[:slug]}/"
end

all_paths = (EXTRA_PAGES + generated_paths).uniq
sitemap = +"<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
sitemap << "<urlset xmlns=\"http://www.sitemaps.org/schemas/sitemap/0.9\">\n"
all_paths.each do |path|
  loc = path.empty? ? "#{DOMAIN}/" : "#{DOMAIN}/#{path}"
  sitemap << "  <url>\n"
  sitemap << "    <loc>#{loc}</loc>\n"
  sitemap << "    <lastmod>2026-03-18</lastmod>\n"
  sitemap << "    <changefreq>weekly</changefreq>\n"
  sitemap << "    <priority>#{path.empty? ? '1.0' : '0.8'}</priority>\n"
  sitemap << "  </url>\n"
end
sitemap << "</urlset>\n"

File.write(File.join(ROOT, "sitemap.xml"), sitemap)
