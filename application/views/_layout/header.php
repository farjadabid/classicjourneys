<!-- <div id="Header">
    <header>
        <div class="container">
            <div class="main-navigate">
                <div class="row align-items-center">
                    <div class="col-md-2 col-sm-2 col-9">
                        <div class="logo">
                            <a href="<?= base_url() ?>"><img alt="" class="img-responsive" src="<?= base_url() ?>assets/front_assets/images/logo.png"></a>
                        </div>
                    </div>
                    <div class="col-md-8 d-none d-md-block ">
                        <ul id="menu">
                            <li class="active"><a href="<?= base_url() ?>">Home</a></li>
                            <li><a href="<?= base_url() ?>about">About us</a></li>
                            <li><a href="<?= base_url() ?>stories">Stories</a></li>
                            <li><a href="<?= base_url() ?>virtualevent">Virtual Events</a></li>
                            <li><a href="<?= base_url() ?>faqs">FAQs</a></li>
                            <!-- <li><a href="upload.html">Upload Stories</a></li> 
                            <li><a href="<?= base_url() ?>contact_us">Contact us</a></li>
                        </ul>
                    </div>
                    <div class="col-md-2 d-flex align-items-center gap-2 justify-content-end">
                        <div class="search-box">
                            <a href="" class="search-icon"><i class="fal fa-search" aria-hidden="true"></i></a>
                            <div class="search-form">
                                <form action="#">
                                    <input type="text" placeholder="Search">
                                    <button><i class="fal fa-search" aria-hidden="true"></i></button>
                                </form>
                            </div>
                        </div>
                        <? if ($this->userid > 0) { ?>
                            <a href="<?= base_url() ?>dashboard" class="btn-sign" style="font-size: 10px;">Dashboard<i class="fa-solid fa-user"></i></a>
                        <? } else { ?>
                            <a href="<?= base_url() ?>login" class="btn-sign">
                                Sign up <i class="fa-solid fa-user"></i>
                            </a>
                        <? } ?>
                    </div>
                </div>
            </div>
        </div>
    </header>
</div> -->

<header class="site-header" id="top">
    <div class="container nav-wrap">
      <a class="brand" href="<?= base_url() ?>" aria-label="Classic Journeys home">
        <img src="<?= base_url() ?>assets/uploads/logo/classic-journeys-logo.png" alt="Classic Journeys Private Limited">
      </a>
      <nav class="desktop-nav" aria-label="Main navigation">
        <!-- <a href="#packages">Packages</a> -->
        <a href="#services">Services</a>
        <a href="#why-us">Why us</a>
        <a href="#process">How it works</a>
        <a href="#plan">Contact</a>
      </nav>
      <div class="nav-actions">
        <a class="icon-button whatsapp" href="https://wa.me/923302859784" target="_blank" rel="noopener" aria-label="Chat with Classic Journeys on WhatsApp">
          <!-- <i data-lucide="message-circle" aria-hidden="true"></i> -->
           <i class="fab fa-whatsapp"></i>
        </a>
        <a class="button button-small" href="#plan">Plan my trip</a>
        <button class="icon-button menu-toggle" type="button" aria-expanded="false" aria-controls="mobile-menu" aria-label="Open menu">
          <i data-lucide="menu" aria-hidden="true"></i>
        </button>
      </div>
    </div>
    <nav class="mobile-menu" id="mobile-menu" aria-label="Mobile navigation" hidden>
      <a href="#packages">Packages</a>
      <a href="services.html">Services</a>
      <a href="about.html">Why us</a>
      <a href="how-it-works.html">How it works</a>
      <a href="contact.html">Contact</a>
    </nav>
  </header>

      <script>
        window.onload = function() {
            // Search
            $('.search-box a').click(function(e) {
                e.preventDefault();
                if ($(this).hasClass('show-search')) {
                    $(this).removeClass('show-search');
                    $(this).find('i').removeClass('fa-times');
                    $(this).find('i').addClass('fa-search');
                } else {
                    $(this).addClass('show-search');
                    $(this).find('i').removeClass('fa-search');
                    $(this).find('i').addClass('fa-times');
                }
            });
            // Search

            $(function() {
                $('#menu').slicknav();
            });
        }
    </script>