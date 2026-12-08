// Menu Nav
$(document).ready(function () {
  const applyInitialState = () => {
    const widthwindow = $(window).width();
    if (widthwindow <= 1199) {
      // Ensure sidebar is hidden on mobile by default
      $(".app-page-header").addClass("close_icon");
      $(".app-sidebar-wrapper")
        .addClass("close_icon")
        .removeClass("show-sidebar");
      $(".app-sidebar").removeClass("nav-folded side-nav-hover show-sidebar");
    } else {
      // Remove close_icon on desktop and ensure sidebar is visible
      $(".app-page-header").removeClass("close_icon");
      $(".app-sidebar-wrapper").removeClass("close_icon show-sidebar");
      $(".app-sidebar").removeClass("show-sidebar");
    }
  };

  // Apply immediately on page load
  applyInitialState();

  $(window).on("resize", applyInitialState);

  $(".toggle-sidebar").on("click", function () {
    const widthwindow = $(window).width();
    if (widthwindow > 1199) {
      // Desktop behavior - toggle folded state
      $(".app-sidebar").toggleClass("nav-folded");
      $(".app-page-header").toggleClass("close_icon");
      $(".app-sidebar-wrapper").toggleClass("close_icon");
    } else {
      // Mobile behavior - toggle sidebar visibility
      const isShowing = $(".app-sidebar").hasClass("show-sidebar");

      $(".app-sidebar")
        .removeClass("nav-folded side-nav-hover")
        .toggleClass("show-sidebar");
      $(".app-sidebar-wrapper").toggleClass("show-sidebar");
      $(".app-page-header").toggleClass("close_icon");

      // Toggle mobile overlay
      $(".mobile-sidebar-overlay").toggleClass("active", !isShowing);
    }
    $(this).toggleClass("active");
  });

  // Only allow hover effect on desktop
  $(document).on("mouseenter", ".app-sidebar", function () {
    const widthwindow = $(window).width();
    if (widthwindow > 1199 && $(this).hasClass("nav-folded")) {
      $(this).addClass("side-nav-hover");
    }
  });

  $(document).on("mouseleave", ".app-sidebar", function () {
    const widthwindow = $(window).width();
    if (widthwindow > 1199 && $(this).hasClass("nav-folded")) {
      $(this).removeClass("side-nav-hover");
    }
  });

  // Close sidebar when clicking on mobile overlay
  $(".mobile-sidebar-overlay").on("click", function () {
    if ($(window).width() <= 1199) {
      $(".app-sidebar").removeClass("show-sidebar");
      $(".app-sidebar-wrapper").removeClass("show-sidebar");
      $(".mobile-sidebar-overlay").removeClass("active");
      $(".toggle-sidebar").removeClass("active");
    }
  });
});

// Initialize sidebar
$("#sidebar__active").on("click", function () {
  if (window.innerWidth > 0 && window.innerWidth <= 1199) {
    $(".app-sidebar").toggleClass("close_sidebar");
  } else {
    $(".app-sidebar").toggleClass("collapsed");
  }
  $(".app__offcanvas-overlay").toggleClass("overlay-open");
});

$(".app__offcanvas-overlay").on("click", function () {
  $(".app-sidebar").removeClass("collapsed");
  $(".app-sidebar").removeClass("close_sidebar");
  $(".app__offcanvas-overlay").removeClass("overlay-open");
});

$(document).ready(function () {
  $(".has-dropdown").on("click", function (e) {
    e.preventDefault();
    $(".main-menu .slide").removeClass("active");

    const $dropdown = $(this);
    const $submenu = $dropdown.next(".has-submenu-slide-content");
    const $parentSlide = $dropdown.closest(".has-submenu-slide");

    $(".has-submenu-slide-content")
      .not($submenu)
      .slideUp(300, function () {
        $(this).removeClass("open");
        $(this).prev(".has-dropdown").removeClass("open");
        $(this).closest(".has-submenu-slide").removeClass("open");
      });

    $dropdown.toggleClass("open");
    $parentSlide.toggleClass("open");
    $submenu.stop(true, true).slideToggle(300, function () {
      $(this).toggleClass("open", $(this).is(":visible"));
    });
  });
});

// top nav dashboard
$(document).ready(function () {
  $(".user-header-link.has-dropdown").on("click", function (e) {
    e.preventDefault();

    const $this = $(this);
    const $submenu = $this.next(".sub-menu");
    $(".sub-menu").not($submenu).stop(true, true).slideUp(200);

    $submenu.stop(true, true).slideToggle(200);
  });

  $(document).on("click", function (e) {
    if (!$(e.target).closest(".user-header li").length) {
      $(".sub-menu").stop(true, true).slideUp(200);
    }
  });
});

// Prevent sidebar from auto-opening on scroll
document.addEventListener("DOMContentLoaded", function () {
  const scrollContainer = document.querySelector(".all-user-navbar ul");

  if (scrollContainer && window.innerWidth <= 991) {
    scrollContainer.addEventListener("scroll", function () {
      $(".sub-menu").stop(true, true).slideUp(200);
    });
  }

  // Prevent unwanted scroll behavior
  let scrollTimeout;
  $(window).on("scroll", function () {
    clearTimeout(scrollTimeout);
    scrollTimeout = setTimeout(function () {
      if (window.innerWidth <= 1199) {
        $(".sub-menu").stop(true, true).slideUp(200);
      }
    }, 150);
  });
});
