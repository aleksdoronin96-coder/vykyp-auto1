const SITE_PHONE_HREF = "+79607890560";
const SITE_PHONE_TEXT = "+7 (960) 789-05-60";
const SITE_EMAIL = "aleks.doronin96@mail.ru";
const FORM_RECIPIENT_EMAIL = SITE_EMAIL;
// УКАЖИТЕ ЗДЕСЬ КОНТАКТЫ И EMAIL ДЛЯ ПОЛУЧЕНИЯ ЗАЯВОК:
// 1. Замените SITE_PHONE_HREF, SITE_PHONE_TEXT и SITE_EMAIL на ваши данные.
// 2. Формы используют FormSubmit: https://formsubmit.co/
// 3. После первой отправки сервис попросит подтвердить email-владельца.
// 4. Для продакшена при желании можно заменить FormSubmit на Formspree, EmailJS или backend endpoint.
// 5. Если меняете контакты перед публикацией, обновите их также в meta-тегах и JSON-LD внутри HTML-страниц.

const FORM_ENDPOINT_AJAX = `https://formsubmit.co/ajax/${FORM_RECIPIENT_EMAIL}`;
const FORM_ENDPOINT_FALLBACK = `https://formsubmit.co/${FORM_RECIPIENT_EMAIL}`;

const CITY_LINKS = [
  { label: "Москва", href: "/vykup-auto-moskva/" },
  { label: "Санкт-Петербург", href: "/vykup-auto-sankt-peterburg/" },
  { label: "Екатеринбург", href: "/vykup-auto-ekaterinburg/" },
  { label: "Казань", href: "/vykup-auto-kazan/" },
  { label: "Нижний Новгород", href: "/vykup-auto-nizhniy-novgorod/" },
  { label: "Челябинск", href: "/vykup-auto-chelyabinsk/" },
  { label: "Красноярск", href: "/vykup-auto-krasnoyarsk/" },
  { label: "Самара", href: "/vykup-auto-samara/" },
  { label: "Уфа", href: "/vykup-auto-ufa/" },
  { label: "Ростов-на-Дону", href: "/vykup-auto-rostov-na-donu/" },
  { label: "Омск", href: "/vykup-auto-omsk/" },
  { label: "Краснодар", href: "/vykup-auto-krasnodar/" },
  { label: "Воронеж", href: "/vykup-auto-voronezh/" },
  { label: "Пермь", href: "/vykup-auto-perm/" },
  { label: "Волгоград", href: "/vykup-auto-volgograd/" },
  { label: "Саратов", href: "/vykup-auto-saratov/" },
  { label: "Тюмень", href: "/vykup-auto-tyumen/" },
  { label: "Тольятти", href: "/vykup-auto-tolyatti/" },
  { label: "Ижевск", href: "/vykup-auto-izhevsk/" },
  { label: "Барнаул", href: "/vykup-auto-barnaul/" },
  { label: "Ульяновск", href: "/vykup-auto-ulyanovsk/" },
  { label: "Иркутск", href: "/vykup-auto-irkutsk/" },
  { label: "Хабаровск", href: "/vykup-auto-khabarovsk/" },
  { label: "Ярославль", href: "/vykup-auto-yaroslavl/" },
  { label: "Махачкала", href: "/vykup-auto-makhachkala/" },
  { label: "Томск", href: "/vykup-auto-tomsk/" },
  { label: "Оренбург", href: "/vykup-auto-orenburg/" },
  { label: "Кемерово", href: "/vykup-auto-kemerovo/" },
  { label: "Новокузнецк", href: "/vykup-auto-novokuznetsk/" },
  { label: "Владивосток", href: "/vykup-auto-vladivostok/" }
];

const BRAND_LINKS = [
  { label: "Hyundai", href: "/vykup-hyundai-novosibirsk/" },
  { label: "Kia", href: "/vykup-kia-novosibirsk/" },
  { label: "Toyota", href: "/vykup-toyota-novosibirsk/" },
  { label: "LADA", href: "/vykup-lada-novosibirsk/" },
  { label: "Volkswagen", href: "/vykup-volkswagen-novosibirsk/" },
  { label: "Skoda", href: "/vykup-skoda-novosibirsk/" },
  { label: "Renault", href: "/vykup-renault-novosibirsk/" },
  { label: "Nissan", href: "/vykup-nissan-novosibirsk/" },
  { label: "BMW", href: "/vykup-bmw-novosibirsk/" },
  { label: "Mercedes-Benz", href: "/vykup-mercedes-benz-novosibirsk/" },
  { label: "Audi", href: "/vykup-audi-novosibirsk/" },
  { label: "Ford", href: "/vykup-ford-novosibirsk/" },
  { label: "Chevrolet", href: "/vykup-chevrolet-novosibirsk/" },
  { label: "Mazda", href: "/vykup-mazda-novosibirsk/" },
  { label: "Honda", href: "/vykup-honda-novosibirsk/" },
  { label: "Mitsubishi", href: "/vykup-mitsubishi-novosibirsk/" },
  { label: "Lexus", href: "/vykup-lexus-novosibirsk/" },
  { label: "Geely", href: "/vykup-geely-novosibirsk/" },
  { label: "Chery", href: "/vykup-chery-novosibirsk/" },
  { label: "Hyundai Solaris", href: "/vykup-hyundai-solaris-novosibirsk/" },
  { label: "Kia Rio", href: "/vykup-kia-rio-novosibirsk/" }
];

const syncContacts = () => {
  document.querySelectorAll('a[href^="tel:"]').forEach((link) => {
    link.setAttribute("href", `tel:${SITE_PHONE_HREF}`);

    const strong = link.querySelector("strong");

    if (strong) {
      strong.textContent = SITE_PHONE_TEXT;
      return;
    }

    if (/\d/.test(link.textContent)) {
      link.textContent = SITE_PHONE_TEXT;
    }
  });

  document.querySelectorAll('a[href^="mailto:"]').forEach((link) => {
    link.setAttribute("href", `mailto:${SITE_EMAIL}`);

    const strong = link.querySelector("strong");

    if (strong) {
      strong.textContent = SITE_EMAIL;
      return;
    }

    if (link.textContent.includes("@")) {
      link.textContent = SITE_EMAIL;
    }
  });
};

const setCurrentYear = () => {
  const yearNode = document.getElementById("current-year");

  if (yearNode) {
    yearNode.textContent = new Date().getFullYear().toString();
  }
};

const initMobileMenu = () => {
  const toggle = document.querySelector(".nav-toggle");
  const nav = document.querySelector(".site-nav");

  if (!toggle || !nav) {
    return;
  }

  const closeMenu = () => {
    toggle.classList.remove("is-open");
    nav.classList.remove("is-open");
    toggle.setAttribute("aria-expanded", "false");
  };

  toggle.addEventListener("click", () => {
    const isOpen = toggle.classList.toggle("is-open");
    nav.classList.toggle("is-open", isOpen);
    toggle.setAttribute("aria-expanded", String(isOpen));
  });

  nav.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", closeMenu);
  });

  document.addEventListener("click", (event) => {
    if (!nav.classList.contains("is-open")) {
      return;
    }

    if (!nav.contains(event.target) && !toggle.contains(event.target)) {
      closeMenu();
    }
  });
};

const initReveal = () => {
  const items = document.querySelectorAll(".reveal");
  const staggerGroups = document.querySelectorAll(
    ".cards-grid, .process-grid, .trust-proof-grid, .directory-grid, .seo-snippet-grid"
  );

  if (!items.length) {
    return;
  }

  staggerGroups.forEach((group) => {
    Array.from(group.children).forEach((child, index) => {
      if (!child.classList.contains("reveal")) {
        return;
      }

      child.style.transitionDelay = `${Math.min(index, 5) * 70}ms`;
    });
  });

  if (!("IntersectionObserver" in window)) {
    items.forEach((item) => item.classList.add("is-visible"));
    return;
  }

  const observer = new IntersectionObserver(
    (entries, obs) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) {
          return;
        }

        entry.target.classList.add("is-visible");
        obs.unobserve(entry.target);
      });
    },
    {
      threshold: 0.16,
      rootMargin: "0px 0px -30px 0px"
    }
  );

  items.forEach((item) => observer.observe(item));
};

const initFaq = () => {
  const detailsList = document.querySelectorAll(".faq-list details");

  detailsList.forEach((item) => {
    item.addEventListener("toggle", () => {
      if (!item.open) {
        return;
      }

      detailsList.forEach((otherItem) => {
        if (otherItem !== item) {
          otherItem.open = false;
        }
      });
    });
  });
};

const normalizePhone = (value) => {
  const digits = value.replace(/\D/g, "");

  if (!digits) {
    return "";
  }

  let normalized = digits;

  if (normalized.startsWith("8")) {
    normalized = `7${normalized.slice(1)}`;
  }

  if (!normalized.startsWith("7")) {
    normalized = `7${normalized}`;
  }

  normalized = normalized.slice(0, 11);

  const code = normalized.slice(1, 4);
  const first = normalized.slice(4, 7);
  const second = normalized.slice(7, 9);
  const third = normalized.slice(9, 11);

  let formatted = "+7";

  if (code) {
    formatted += ` (${code}`;
  }

  if (code.length === 3) {
    formatted += ")";
  }

  if (first) {
    formatted += ` ${first}`;
  }

  if (second) {
    formatted += `-${second}`;
  }

  if (third) {
    formatted += `-${third}`;
  }

  return formatted;
};

const initPhoneMask = () => {
  const phoneInputs = document.querySelectorAll('input[type="tel"]');

  phoneInputs.forEach((input) => {
    input.addEventListener("input", () => {
      input.value = normalizePhone(input.value);
    });
  });
};

const renderLinkCloud = () => {
  const pathname = window.location.pathname.endsWith("/")
    ? window.location.pathname
    : `${window.location.pathname}/`;

  document.querySelectorAll("[data-city-links]").forEach((container) => {
    const limit = Number(container.dataset.limit || CITY_LINKS.length);

    container.innerHTML = CITY_LINKS.slice(0, limit)
      .map((item) => {
        const activeClass = pathname === item.href ? " is-active" : "";
        return `<a class="link-cloud-item${activeClass}" href="${item.href}">${item.label}</a>`;
      })
      .join("");
  });

  document.querySelectorAll("[data-brand-links]").forEach((container) => {
    const limit = Number(container.dataset.limit || BRAND_LINKS.length);

    container.innerHTML = BRAND_LINKS.slice(0, limit)
      .map((item) => {
        const activeClass = pathname === item.href ? " is-active" : "";
        return `<a class="link-cloud-item${activeClass}" href="${item.href}">${item.label}</a>`;
      })
      .join("");
  });
};

const initQuizForms = () => {
  const quizForms = document.querySelectorAll(".quiz-form");

  quizForms.forEach((form) => {
    const steps = Array.from(form.querySelectorAll(".quiz-step"));
    const progress = form.querySelector("[data-quiz-progress]");
    const counter = form.querySelector("[data-quiz-counter]");
    const backButton = form.querySelector("[data-quiz-back]");
    const nextButton = form.querySelector("[data-quiz-next]");
    const submitButton = form.querySelector("[data-quiz-submit]");
    let currentStep = 0;
    let shouldFocusActiveField = false;

    if (!steps.length) {
      return;
    }

    steps.forEach((step) => {
      step.querySelectorAll("input, select, textarea").forEach((field) => {
        if (field.required) {
          field.dataset.wasRequired = "true";
        }
      });
    });

    const focusActiveField = () => {
      const activeField = steps[currentStep]?.querySelector("input, select, textarea");

      if (!activeField) {
        return;
      }

      requestAnimationFrame(() => {
        activeField.focus({ preventScroll: true });
      });
    };

    const syncStepState = () => {
      steps.forEach((step, index) => {
        const active = index === currentStep;
        step.hidden = !active;
        step.classList.toggle("is-active", active);

        step.querySelectorAll("input, select, textarea").forEach((field) => {
          field.required = active && field.dataset.wasRequired === "true";
        });
      });

      if (progress) {
        progress.style.width = `${((currentStep + 1) / steps.length) * 100}%`;
      }

      if (counter) {
        counter.textContent = `${currentStep + 1} / ${steps.length}`;
      }

      if (backButton) {
        backButton.hidden = currentStep === 0;
      }

      if (nextButton) {
        nextButton.hidden = currentStep === steps.length - 1;
      }

      if (submitButton) {
        submitButton.hidden = currentStep !== steps.length - 1;
      }

      if (shouldFocusActiveField) {
        focusActiveField();
      }
    };

    const validateCurrentStep = () => {
      const fields = steps[currentStep].querySelectorAll("input, select, textarea");

      for (const field of fields) {
        if (!field.checkValidity()) {
          field.reportValidity();
          return false;
        }
      }

      return true;
    };

    form.querySelectorAll(".quiz-chip").forEach((chip) => {
      chip.addEventListener("click", () => {
        const targetId = chip.dataset.target;
        const target = form.querySelector(`#${targetId}`);

        if (!target) {
          return;
        }

        target.value = chip.dataset.value || chip.textContent.trim();
        target.dispatchEvent(new Event("input", { bubbles: true }));

        if (currentStep === 0 && validateCurrentStep() && currentStep < steps.length - 1) {
          currentStep += 1;
          shouldFocusActiveField = true;
          syncStepState();
        }
      });
    });

    form.querySelectorAll(".quiz-step input, .quiz-step select, .quiz-step textarea").forEach((field) => {
      field.addEventListener("keydown", (event) => {
        if (event.key !== "Enter" || currentStep === steps.length - 1) {
          return;
        }

        event.preventDefault();

        if (!validateCurrentStep()) {
          return;
        }

        currentStep += 1;
        shouldFocusActiveField = true;
        syncStepState();
      });
    });

    if (backButton) {
      backButton.addEventListener("click", () => {
        if (currentStep > 0) {
          currentStep -= 1;
          shouldFocusActiveField = true;
          syncStepState();
        }
      });
    }

    if (nextButton) {
      nextButton.addEventListener("click", () => {
        if (!validateCurrentStep()) {
          return;
        }

        if (currentStep < steps.length - 1) {
          currentStep += 1;
          shouldFocusActiveField = true;
          syncStepState();
        }
      });
    }

    form.resetQuizStep = () => {
      currentStep = 0;
      shouldFocusActiveField = false;
      syncStepState();
    };

    syncStepState();
  });
};

const serializeForm = (form) => {
  const formData = new FormData(form);
  const payload = {};

  formData.forEach((value, key) => {
    payload[key] = String(value).trim();
  });

  payload["Страница"] = window.location.href;
  payload["Название формы"] = form.dataset.formName || "Форма сайта";

  return payload;
};

const setFormMessage = (form, type, text) => {
  const message = form.querySelector(".form-message");

  if (!message) {
    return;
  }

  message.textContent = text;
  message.classList.remove("is-success", "is-error");

  if (type) {
    message.classList.add(type === "success" ? "is-success" : "is-error");
  }
};

const initForms = () => {
  const forms = document.querySelectorAll("[data-lead-form]");

  forms.forEach((form) => {
    form.setAttribute("action", FORM_ENDPOINT_FALLBACK);

    const nextField = form.querySelector('input[name="_next"]');
    const thanksUrl = form.dataset.thanksUrl;

    if (nextField && thanksUrl) {
      nextField.value = new URL(thanksUrl, window.location.href).href;
    }

    form.addEventListener("submit", async (event) => {
      const phoneInput = form.querySelector('input[type="tel"]');
      const submitButton = form.querySelector('button[type="submit"]');
      const consentCheckbox = form.querySelector('input[type="checkbox"]');

      if (phoneInput) {
        const digits = phoneInput.value.replace(/\D/g, "");

        if (digits.length < 11) {
          phoneInput.setCustomValidity("Введите телефон полностью.");
          phoneInput.reportValidity();
          event.preventDefault();
          return;
        }

        phoneInput.setCustomValidity("");
      }

      if (consentCheckbox && !consentCheckbox.checked) {
        consentCheckbox.reportValidity();
        event.preventDefault();
        return;
      }

      if (window.location.protocol === "file:") {
        return;
      }

      event.preventDefault();

      if (!submitButton) {
        return;
      }

      const originalButtonText = submitButton.textContent;
      submitButton.disabled = true;
      submitButton.textContent = "Отправляем...";
      setFormMessage(form, "", "");

      try {
        const response = await fetch(FORM_ENDPOINT_AJAX, {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            Accept: "application/json"
          },
          body: JSON.stringify(serializeForm(form))
        });

        if (!response.ok) {
          throw new Error("Form submit failed");
        }

        setFormMessage(
          form,
          "success",
          "Заявка отправлена. Мы свяжемся с вами в ближайшее время."
        );
        form.reset();

        if (form.classList.contains("quiz-form") && typeof form.resetQuizStep === "function") {
          form.resetQuizStep();
        }
      } catch (error) {
        setFormMessage(
          form,
          "error",
          "Не удалось отправить форму автоматически. Попробуйте еще раз через несколько секунд."
        );
      } finally {
        submitButton.disabled = false;
        submitButton.textContent = originalButtonText;
      }
    });
  });
};

const initStickyCta = () => {
  const sticky = document.querySelector(".mobile-sticky-cta");
  const watchTargets = document.querySelectorAll("#hero-quiz, #lead-form");

  if (!sticky || !watchTargets.length || !("IntersectionObserver" in window)) {
    return;
  }

  const visibleTargets = new Set();
  const observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          visibleTargets.add(entry.target.id);
        } else {
          visibleTargets.delete(entry.target.id);
        }
      });

      sticky.classList.toggle("is-hidden", visibleTargets.size > 0);
    },
    {
      threshold: 0.24
    }
  );

  watchTargets.forEach((target) => observer.observe(target));
};

document.addEventListener("DOMContentLoaded", () => {
  syncContacts();
  renderLinkCloud();
  setCurrentYear();
  initMobileMenu();
  initReveal();
  initFaq();
  initPhoneMask();
  initQuizForms();
  initForms();
  initStickyCta();
});
