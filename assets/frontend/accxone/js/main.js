// ==================================================
// * Project Name   : Gamkon - Subscription-Based On Demand Online Account Selling Marketplace
// * File           :  JS Base
// * Version        :  1.0
// * Last change    :  Aug 2025, Saturday
// * Author         :  tdevs (https://codecanyon.net/user/tdevs/portfolio)
// ==================================================

(function ($) {
  "use strict";
  /*======================================
  Preloader js
  ========================================*/
  var windowOn = $(window);
  $(window).on("load", function () {
    $("#preloader").fadeOut(500);
  });

  window.onload = function () {
    $("#preloader").fadeOut(500);
  };

  /*======================================
  back-to-top js
  ========================================*/
  $(document).ready(function () {
    "use strict";

    var progressPath = document.querySelector(".progress-wrap path");

    if (!progressPath) {
      // console.warn(".progress-wrap path not found in DOM");
      return;
    }

    var pathLength = progressPath.getTotalLength();
    progressPath.style.transition = progressPath.style.WebkitTransition =
      "none";
    progressPath.style.strokeDasharray = pathLength + " " + pathLength;
    progressPath.style.strokeDashoffset = pathLength;
    progressPath.getBoundingClientRect();
    progressPath.style.transition = progressPath.style.WebkitTransition =
      "stroke-dashoffset 10ms linear";

    var updateProgress = function () {
      const scrollTop = window.scrollY || document.documentElement.scrollTop;
      const windowHeight = window.innerHeight;
      const bodyHeight = document.body.scrollHeight;

      const totalScrollableHeight = bodyHeight - windowHeight;
      const scrollPercentage = (scrollTop / totalScrollableHeight) * 100;
      const progress = pathLength - (scrollPercentage / 100) * pathLength;
      progressPath.style.strokeDashoffset = progress;
    };

    updateProgress();
    $(window).scroll(updateProgress);

    var offset = 50;
    var duration = 550;

    $(window).on("scroll resize", updateProgress);

    $(window).on("scroll", function () {
      if ($(this).scrollTop() > offset) {
        $(".progress-wrap").addClass("active-progress");
      } else {
        $(".progress-wrap").removeClass("active-progress");
      }
    });

    $(".progress-wrap").on("click", function (event) {
      event.preventDefault();
      $("html, body").animate({ scrollTop: 0 }, duration);
      return false;
    });
  });

  /*======================================
  Data Css js
  ========================================*/


  function loadBgImage() {
    $("[data-background").each(function () {
      $(this).css(
        "background-image",
        "url( " + $(this).attr("data-background") + "  )"
      );
    });
  }
  loadBgImage();

  window.loadBgImage = loadBgImage;

  $("[data-width]").each(function () {
    $(this).css("width", $(this).attr("data-width"));
  });

  $("[data-bg-color]").each(function () {
    $(this).css("background-color", $(this).attr("data-bg-color"));
  });

  /*======================================
  Offcanvas js
  ========================================*/
  $(".td-offcanvas-toggle").on("click", function () {
    $(".td-offcanvas").addClass("td-offcanvas-open");
    $(".td-offcanvas-overlay").addClass("td-offcanvas-overlay-open");
  });
  $(".td-offcanvas-close-toggle,.td-offcanvas-overlay").on(
    "click",
    function () {
      $(".td-offcanvas").removeClass("td-offcanvas-open");
      $(".td-offcanvas-overlay").removeClass("td-offcanvas-overlay-open");
    }
  );

  /*======================================
  Nice Select Js
  ========================================*/
  if ($.fn.niceSelect) {
    // check if plugin loaded
    $(
      ".nice-select-active, .nice-select-sort, .nice-select-categories"
    ).niceSelect();
  }

  /*======================================
    Header search suggestion and dropdown functionality js
  ========================================*/
  $(document).ready(function () {
    // Handle search input focus
    $('.search input[type="text"]').on("focus", function () {
      $(".search-suggestion-box").addClass("open");
      $(".search-dropdown-lists").removeClass("open");
      $(this).addClass("open");
      updateFullPageOverlayState();
    });

    // Handle dropdown button click
    $(".search-dropdown").on("click", function () {
      const dropdownOpen = $(".search-dropdown-lists").hasClass("open");
      $(".search-dropdown-lists").toggleClass("open", !dropdownOpen);
      $(".search-suggestion-box").removeClass("open");
      $('.search input[type="text"]').toggleClass("open", !dropdownOpen);
      updateFullPageOverlayState();
    });

    // Close all on click outside
    $(document).on("click", function (e) {
      if (!$(e.target).closest(".search").length) {
        $(".search-suggestion-box, .search-dropdown-lists").removeClass("open");
        $('.search input[type="text"]').removeClass("open");
        $(".search-dropdown").removeClass("open");
      }
      updateFullPageOverlayState();
    });

    // Close search-suggestion-box when clicking on suggestion-button
    $(".recently-search-buttons").on(
      "click",
      ".suggestion-button",
      function (e) {
        if (!$(e.target).closest(".close").length) {
          $(".search-suggestion-box").removeClass("open");
          $(".search input[type='text']").removeClass("open");
        }
        updateFullPageOverlayState();
      }
    );

    // Remove suggestion-button when the close button is clicked
    $(".recently-search-buttons").on("click", ".close", function (e) {
      e.stopPropagation();
      $(this).closest(".suggestion-button").remove();
    });

    // Close search-suggestion-box when clicking on top-search-button
    $(".top-search-buttons").on("click", ".top-search-button", function () {
      $(".search-suggestion-box").removeClass("open");
      $(".search input[type='text']").removeClass("open");
      updateFullPageOverlayState();
    });

    // Close search-dropdown-lists when clicking a category-btn
    $(".category-btn").on("click", function () {
      $(".search-dropdown-lists").removeClass("open");
      $(".search input[type='text']").removeClass("open");
      updateFullPageOverlayState();
    });

    // Close both search-suggestion-box and search-dropdown-lists on pressing Enter in input
    $('.search input[type="text"]').on("keypress", function (e) {
      if (e.which === 13) {
        $(".search-suggestion-box, .search-dropdown-lists").removeClass("open");
        $(this).removeClass("open");
        updateFullPageOverlayState();
      }
    });

    // Bootstrap handles notification and chat dropdowns automatically
    // Listen to Bootstrap dropdown events to update overlay
    $('.notification-panel, .header-chat-panel').on('show.bs.dropdown', function () {
      updateFullPageOverlayState();
    });

    $('.notification-panel, .header-chat-panel').on('hide.bs.dropdown', function () {
      updateFullPageOverlayState();
    });

    // Handle user content toggle
    $(".user").on("click", function (event) {
      event.stopPropagation();
      $(".user-content").toggleClass("open");
      updateFullPageOverlayState();
    });

    $(document).on("click", function (e) {
      if (!$(e.target).closest(".user, .user-content").length) {
        $(".user-content").removeClass("open");
        updateFullPageOverlayState();
      }
    });

    // Set data attributes for each category button
    $(".category-btn").each(function () {
      const categoryText = $(this).find("p").text();
      $(this).attr("data-category", categoryText);
    });

    // Handle click events on category buttons
    $(".category-btn").on("click", function (e) {
      const categoryValue = $(this).data("category");

      // Update search-dropdown data-value and text dynamically
      $(".search-dropdown").attr(
        "data-value",
        categoryValue
      ).html(`${categoryValue} <div class="arrow">
      <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 20 20" fill="none">
        <path d="M5 7.5L10 12.5L15 7.5" stroke="#080808" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/>
      </svg>
    </div>`);
    });

    // Utility: Update input state
    function updateInputState() {
      if (
        $(".search-suggestion-box").hasClass("open") ||
        $(".search-dropdown-lists").hasClass("open")
      ) {
        $('.search input[type="text"]').addClass("open");
      } else {
        $('.search input[type="text"]').removeClass("open");
      }
    }

    // Handle nice-select-active open state
    $(".nice-select-active").on("click", function () {
      updateFullPageOverlayState();
    });

    // Utility: Update full-page overlay state
    function updateFullPageOverlayState() {
      if (
        $(".search-suggestion-box").hasClass("open") ||
        $(".search-dropdown-lists").hasClass("open") ||
        $(".notification-panel").hasClass("show") ||
        $(".header-chat-panel").hasClass("show") ||
        $(".user-content").hasClass("open")
        // $('.nice-select-active').hasClass('open')
      ) {
        $(".full-page-overlay").addClass("open");
      } else {
        $(".full-page-overlay").removeClass("open");
      }
    }

    // Call `updateInputState` whenever boxes open or close
    $(
      '.search-dropdown, .search input[type="text"], .category-btn, .suggestion-button, .close, .top-search-button'
    ).on("click", function () {
      updateInputState();
      updateFullPageOverlayState();
    });
  });

  // mobile search popup
  $(document).ready(function () {
    const $popup = $(".mobile-search-popup");
    const $button = $(".mobile-search-button");
    const $closeButton = $(".close");

    $button.on("click", function (e) {
      e.stopPropagation();
      $popup.toggleClass("open");
    });

    $closeButton.on("click", function () {
      $popup.removeClass("open");
    });

    $(document).on("click", function (e) {
      if (!$popup.is(e.target) && $popup.has(e.target).length === 0) {
        $popup.removeClass("open");
      }
    });
  });

  /*======================================
  Mobile menu js
  ========================================*/
  $(".td-offcanvas-toggle").on("click", function () {
    $(".td-offcanvas").addClass("td-offcanvas-open");
    $(".td-offcanvas-overlay").addClass("td-offcanvas-overlay-open");
  });
  $(".td-offcanvas-close-toggle,.td-offcanvas-overlay").on(
    "click",
    function () {
      $(".td-offcanvas").removeClass("td-offcanvas-open");
      $(".td-offcanvas-overlay").removeClass("td-offcanvas-overlay-open");
    }
  );

  /*======================================
  Initialize toster menu js
  ========================================*/
  document.querySelectorAll(".td-alert-box .close-btn").forEach((btn) => {
    btn.addEventListener("click", function () {
      const alertBox = this.closest(".td-alert-box");
      alertBox.classList.add("hidden");
      setTimeout(() => {
        alertBox.style.display = "none";
      }, 400);
    });
  });

  /*======================================
  password show hide js
  ========================================*/
  $(".eyeicon").on("click", function () {
    const $eyeIcon = $(this);
    const $inputField = $eyeIcon.closest(".input-field").find("input");
    const $img = $eyeIcon.find("img");
    const $icon = $eyeIcon.find("i");
    const eyeCloseSrc = $eyeIcon.data("eye-close");
    const eyeOpenSrc = $eyeIcon.data("eye-open");

    if ($inputField.attr("type") === "password") {
      // Show password
      $inputField.attr("type", "text");

      if ($img.length) {
        $img.attr("src", eyeCloseSrc);
      }
      if ($icon.length) {
        $icon.removeClass("fa-eye").addClass("fa-eye-slash");
      }
    } else {
      // Hide password
      $inputField.attr("type", "password");

      if ($img.length) {
        $img.attr("src", eyeOpenSrc);
      }
      if ($icon.length) {
        $icon.removeClass("fa-eye-slash").addClass("fa-eye");
      }
    }
  });

  /*======================================
  OTP Verification js
  ========================================*/
  (function ($) {
    "use strict";

    $(document).ready(function () {
      var $form = $("#otp-form");
      if ($form.length === 0) return; // Safety check

      var $inputs = $form.find(".otp-verification input");

      var KEY_CODES = {
        BACKSPACE: 8,
        ARROW_LEFT: 37,
        ARROW_RIGHT: 39,
      };

      // Move to next input on typing
      function handleInput() {
        var $input = $(this);
        var value = $input.val();
        var $next = $input.next("input");

        if (value && $next.length) {
          $next.focus();
          if ($next.val()) $next.select();
        }
      }

      // Paste support (auto fill)
      function handlePaste(e) {
        var pasteData = e.originalEvent.clipboardData
          .getData("text")
          .slice(0, $inputs.length);

        $inputs.each(function (i) {
          $(this).val(pasteData[i] || "");
        });
      }

      // Backspace navigation
      function handleBackspace(e) {
        var $input = $(this);

        if (!$input.val()) {
          var $prev = $input.prev("input");
          if ($prev.length) $prev.focus();
        }
      }

      // Arrow key navigation
      function handleArrows(e) {
        var $input = $(this);

        if (e.keyCode === KEY_CODES.ARROW_LEFT) {
          var $prev = $input.prev("input");
          if ($prev.length) $prev.focus();
        }

        if (e.keyCode === KEY_CODES.ARROW_RIGHT) {
          var $next = $input.next("input");
          if ($next.length) $next.focus();
        }
      }

      // Apply events to each input
      $inputs.on("focus", function () {
        var input = this;
        setTimeout(function () {
          input.select();
        }, 0);
      });

      $inputs.on("input", handleInput);
      $inputs.on("paste", handlePaste);
      $inputs.on("keydown", function (e) {
        if (e.keyCode === KEY_CODES.BACKSPACE) {
          handleBackspace.call(this, e);
        }
        if (
          e.keyCode === KEY_CODES.ARROW_LEFT ||
          e.keyCode === KEY_CODES.ARROW_RIGHT
        ) {
          handleArrows.call(this, e);
        }
      });

      // Form submit
      $form.on("submit", function (e) {
        var otp = "";
        $inputs.each(function () {
          otp += $(this).val();
        });

        console.log("OTP Submitted:", otp);
      });
    });
  })(jQuery);

  // copy input
  $(document).ready(function () {
    $(".copy-btn").on("click", function () {
      const $button = $(this);
      const $input = $button.siblings("input");

      $input[0].select();
      document.execCommand("copy");
      $button.text("Copied");

      setTimeout(function () {
        $button.text("Copy");
      }, 1000);
    });
  });

  /*======================================
  Initialize Select2 Js
  ========================================*/
  $(function () {
    if (!$.fn.select2) return;

    // Function to render icons with optional images and icons
    function renderIcon(option) {
      if (!option.id) return option.text;

      const $el = $(option.element);
      const imgSrc = $el.data("image");
      const iconClass = $el.data("icon");

      const imgHtml = imgSrc
        ? `<img src="${imgSrc}" alt="" style="width:20px; height:14px; object-fit:cover; margin-inline-end:6px;">`
        : "";
      const iconHtml = iconClass
        ? `<i class="${iconClass}" style="margin-inline-end:6px;"></i>`
        : "";

      return $(
        `<span class="d-flex align-items-center">${imgHtml}${iconHtml}${option.text}</span>`
      );
    }

    // Function to render flags
    function renderFlag(option) {
      if (!option.id) return option.text;

      const flagClass = $(option.element).data("icon");
      const flagHtml = flagClass
        ? `<i class="${flagClass}" style="margin-inline-end:6px;"></i>`
        : "";

      return $(
        `<span class="d-flex align-items-center">${flagHtml}${option.text}</span>`
      );
    }

    // Initialize Select2 with Icons & Images
    $(".select2Icons").each(function () {
      $(this).select2({
        dropdownParent: $(this).parent(),
        templateResult: renderIcon,
        templateSelection: renderIcon,
        escapeMarkup: function (markup) {
          return markup;
        },
        width: "100%",
      });
    });

    // Initialize Select2 with Flags
    $(".defaultselect2").each(function () {
      $(this).select2({
        dropdownParent: $(this).parent(),
        templateResult: renderFlag,
        templateSelection: function (option) {
          if ($(this).attr("multiple")) return option.text;
          return renderFlag(option);
        },
        minimumResultsForSearch: -1,
        escapeMarkup: function (markup) {
          return markup;
        },
        width: "100%",
      });
    });

    // Fix width breaking issue on window resize
    $(window)
      .on("resize", function () {
        $(".select2").each(function () {
          const $this = $(this);
          const parentWidth = $this.parent().width();
          const select2Container = $this.data("select2")?.$container;
          if (select2Container) {
            select2Container.css("width", parentWidth);
          }
        });
      })
      .trigger("resize");
  });

  // This function is still needed for the image selects, but won't be used for the simple select
  function formatOption(option) {
    if (!option.id) return option.text;
    var $option = $(
      '<span><img src="' +
      $(option.element).data("image") +
      '" class="img-flag" /> ' +
      option.text +
      "</span>"
    );
    return $option;
  }

  /*======================================
  custom file upload system Js
  ========================================*/
  $(".upload-thumb").each(function () {
    initUploadThumb($(this));
  });

  window.initUploadThumb = initUploadThumb;

  function initUploadThumb($thumb) {
    const $input = $thumb.find(".file-upload-input");
    const $thumbImg = $thumb.find(".upload-thumb-img");
    const $thumbContent = $thumb.find(".upload-thumb-content");
    const $attachFile = $thumb.find(".attach-file");

    // Open input on clicking "Attach File"
    $attachFile.on("click", function (e) {
      e.preventDefault();
      $input.trigger("click");
    });

    // Click on the container
    $thumb.on("click", function (e) {
      if ($(e.target).closest(".delete-btn").length) return;

      if (
        $(e.target).is(".upload-thumb") ||
        $(e.target).is(".upload-thumb-content") ||
        $(e.target).closest(".upload-thumb-content").length
      ) {
        $input.trigger("click");
      }
    });

    // Input change
    $input.on("change", function (e) {
      const files = e.target.files;
      if (files.length > 0) {
        processFiles(files, $thumbImg, $thumbContent, $input);
      }
    });

    // Drag Over
    $thumb.on("dragover", function (e) {
      e.preventDefault();
      e.stopPropagation();
      $thumb.addClass("drag-over");
    });

    // Drag Leave
    $thumb.on("dragleave", function (e) {
      e.preventDefault();
      e.stopPropagation();
      $thumb.removeClass("drag-over");
    });

    // Drop
    $thumb.on("drop", function (e) {
      e.preventDefault();
      e.stopPropagation();
      $thumb.removeClass("drag-over");

      const files = e.originalEvent.dataTransfer.files;
      if (files.length > 0) {
        $input[0].files = files;
        $input.trigger("change");
      }
    });
  }

  function processFiles(files, $uploadThumbImg, $uploadThumbContent, $input) {
    $uploadThumbImg.empty(); // Replace old files

    $.each(files, function (i, file) {
      const imageBox = $('<div class="image-box"></div>');
      const deleteBtn = $('<span class="delete-btn">x</span>');

      deleteBtn.on("click", function (e) {
        e.preventDefault();
        e.stopPropagation();
        imageBox.remove();
        checkEmptyState($uploadThumbImg, $uploadThumbContent, $input);
      });

      imageBox.append(deleteBtn);

      if (file.type.match("image.*")) {
        const reader = new FileReader();
        reader.onload = function (e) {
          const img = $("<img>").attr("src", e.target.result);
          imageBox.append(img);
          $uploadThumbImg.append(imageBox);
          updateUploadState($uploadThumbImg, $uploadThumbContent);
        };
        reader.readAsDataURL(file);
      } else {
        const info = $('<div class="file-info"></div>').text(file.name);
        imageBox.append(info);
        $uploadThumbImg.append(imageBox);
        updateUploadState($uploadThumbImg, $uploadThumbContent);
      }
    });
  }

  function updateUploadState($uploadThumbImg, $uploadThumbContent) {
    $uploadThumbImg.addClass("has-img");
    $uploadThumbContent.addClass("has-img");
  }

  function checkEmptyState($uploadThumbImg, $uploadThumbContent, $input) {
    if ($uploadThumbImg.children().length === 0) {
      $uploadThumbImg.removeClass("has-img");
      $uploadThumbContent.removeClass("has-img");
      $input.val("");
    }
  }

  /*======================================
  Tooltip activation Select2 Js
  ========================================*/
  var tooltipTriggerList = [].slice.call(
    document.querySelectorAll('[data-bs-toggle="tooltip"]')
  );
  var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
    return new bootstrap.Tooltip(tooltipTriggerEl);
  });

  /*======================================
  custom language dropdown Js
  ========================================*/
  $(document).ready(function () {
    const $overlay = $(".full-page-overlay2");
    $(".button-trigger").on("click", function (e) {
      e.stopPropagation();
      const $this = $(this);
      const $dropdown = $this.siblings(".language-dropdown");
      const isOpen = $dropdown.hasClass("open");
      $(".language-dropdown").removeClass("open");
      $overlay.removeClass("open");
      if (!isOpen) {
        $dropdown.addClass("open");
        $overlay.addClass("open");
      }
    });

    $(".language-dropdown a").on("click", function (e) {
      const $this = $(this);
      const langFull = $this.text().trim();
      const langShort = langFull.substring(0, 2);
      $(".language-dropdown a").removeClass("active");
      $this.addClass("active");
      $this
        .closest(".custom-language-dropdown")
        .find(".button-trigger")
        .text(langShort);

      $(".language-dropdown").removeClass("open");
      $overlay.removeClass("open");
    });

    $(document).on("click", function (e) {
      if (!$(e.target).closest(".custom-language-dropdown").length) {
        $(".language-dropdown").removeClass("open");
        $overlay.removeClass("open");
      }
    });

    $overlay.on("click", function () {
      $(".language-dropdown").removeClass("open");
      $overlay.removeClass("open");
    });
  });

  /*======================================
  Category slider Js
  ========================================*/
  if ($(".myCategorySwiper").length > 0) {
    const swiper = new Swiper(".myCategorySwiper", {
      slidesPerView: 1,
      spaceBetween: 10,
      autoplay: {
        delay: 3000,
      },
      speed: 600,
      loop: true,
      navigation: {
        nextEl: ".flash-sale-swiper-next",
        prevEl: ".flash-sale-swiper-prev",
      },
      breakpoints: {
        320: {
          slidesPerView: 1,
        },
        576: {
          slidesPerView: 2,
        },
        768: {
          slidesPerView: 3,
        },
        992: {
          slidesPerView: 4,
        },
        1200: {
          slidesPerView: 5,
        },
        1400: {
          slidesPerView: 7,
        },
        1920: {
          slidesPerView: 7,
        },
      },
    });
  }

  /*======================================
  Browsing history slider Js
  ========================================*/
  if ($(".myBrowsingHistorySwiper").length > 0) {
    var cosnt = new Swiper(".myBrowsingHistorySwiper", {
      slidesPerView: 1,
      spaceBetween: 24,
      navigation: {
        nextEl: ".swiper-browsingHistory-button-next",
        prevEl: ".swiper-browsingHistory-button-prev",
      },
      pagination: {
        el: ".swiper-pagination",
        clickable: true,
      },
      breakpoints: {
        320: {
          slidesPerView: 1,
        },
        576: {
          slidesPerView: 1,
        },
        768: {
          slidesPerView: 2,
        },
        992: {
          slidesPerView: 3,
        },
        1200: {
          slidesPerView: 3,
        },
        1400: {
          slidesPerView: 4,
        },
        1920: {
          slidesPerView: 4,
        },
      },
    });
  }

  /*======================================
  Initialize Testimonial Active Js
  ========================================*/
  if ($(".testimonial_active").length > 0) {
    const activitySliderFive = new Swiper(".testimonial_active", {
      loop: true,
      spaceBetween: 24,
      loopedSlides: 6,
      autoplay: {
        delay: 3000,
        disableOnInteraction: false,
      },
      slidesPerView: 3,
      pagination: {
        el: ".slider-pagination",
        clickable: true,
      },
      navigation: {
        nextEl: ".testimonial-btn-next",
        prevEl: ".testimonial-btn-prev",
      },
      breakpoints: {
        1400: { slidesPerView: 4 },
        1200: { slidesPerView: 3 },
        992: { slidesPerView: 3 },
        768: { slidesPerView: 2 },
        576: { slidesPerView: 1 },
        451: { slidesPerView: 1 },
        0: { slidesPerView: 1 },
      },
    });
  }

  /*======================================
  Initialize Popular Sellers Js
  ========================================*/
  if ($(".popular_sellers_active").length > 0) {
    const activitySliderFive = new Swiper(".popular_sellers_active", {
      loop: true,
      spaceBetween: 24,
      loopedSlides: 6,
      autoplay: {
        delay: 3000,
        disableOnInteraction: false,
      },
      slidesPerView: 3,
      pagination: {
        el: ".popular-sellers-pagination",
        clickable: true,
      },
      navigation: {
        nextEl: ".popular-btn-next",
        prevEl: ".popular-btn-prev",
      },
      breakpoints: {
        1400: { slidesPerView: 4 },
        1200: { slidesPerView: 3 },
        992: { slidesPerView: 3 },
        768: { slidesPerView: 2 },
        576: { slidesPerView: 2 },
        451: { slidesPerView: 1 },
        0: { slidesPerView: 1 },
      },
    });
  }

  /*======================================
  Initialize Flash Sale Js
  ========================================*/
  if ($(".flash_sale_active").length > 0) {
    const activitySliderFive = new Swiper(".flash_sale_active", {
      loop: true,
      spaceBetween: 24,
      loopedSlides: 6,
      autoplay: {
        delay: 3000,
        disableOnInteraction: false,
      },
      slidesPerView: 3,
      pagination: {
        el: ".slider-pagination",
        clickable: true,
      },
      navigation: {
        nextEl: ".popular-btn-next",
        prevEl: ".popular-btn-prev",
      },
      breakpoints: {
        1400: { slidesPerView: 4 },
        1200: { slidesPerView: 3 },
        992: { slidesPerView: 3 },
        768: { slidesPerView: 2 },
        480: { slidesPerView: 2 },
        0: { slidesPerView: 1 },
      },
    });
  }

  /*======================================
  Initialize Flash Sale Timer Js
  ========================================*/
  document.addEventListener('DOMContentLoaded', () => {
    const endDate = new Date('2026-08-30T23:59:59');
    const daysEl = document.getElementById('days');
    const hoursEl = document.getElementById('hours');
    const minutesEl = document.getElementById('minutes');
    const secondsEl = document.getElementById('seconds');

    if (daysEl && hoursEl && minutesEl && secondsEl) {
      function updateTimer() {
        const now = new Date();
        const timeLeft = endDate - now;

        if (timeLeft <= 0) {
          clearInterval(timerInterval);
          // Optionally, display an expired message or hide the timer
          return;
        }

        const days = Math.floor(timeLeft / (1000 * 60 * 60 * 24));
        const hours = Math.floor((timeLeft % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        const minutes = Math.floor((timeLeft % (1000 * 60 * 60)) / (1000 * 60));
        const seconds = Math.floor((timeLeft % (1000 * 60)) / 1000);

        daysEl.textContent = days;
        hoursEl.textContent = hours;
        minutesEl.textContent = minutes;
        secondsEl.textContent = seconds;
      }

      const timerInterval = setInterval(updateTimer, 1000);
      updateTimer();
    }
  });
})(jQuery);
