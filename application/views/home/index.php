  <main id="main">
     <section class="hero" aria-labelledby="hero-title">
        <img class="hero-image" src="<?= base_url() ?>assets/uploads/images/hero-travel.png" alt="Luxury seaplane waiting on a clear tropical lagoon">
        <div class="hero-shade"></div>
        <div class="container hero-content">
           <p class="eyebrow">Tailor-made travel from Pakistan</p>
           <h1 id="hero-title">See the world.<br>We’ll handle the rest.</h1>
           <p class="hero-copy">From the first flight to the final transfer, we shape every detail around the way you want to travel.</p>
           <div class="hero-actions">
              <a class="button" href="#plan">Start planning <i data-lucide="arrow-up-right" aria-hidden="true"></i></a>
              <a class="text-link" href="tel:+923302859784"><i data-lucide="phone" aria-hidden="true"></i> +92 330 2859784</a>
           </div>
           <div class="hero-proof" aria-label="Service highlights">
              <span><i data-lucide="headphones" aria-hidden="true"></i> Personal support</span>
              <span><i data-lucide="sparkles" aria-hidden="true"></i> Trips made for you</span>
           </div>
        </div>
     </section>

     <section class="intro section" id="services">
        <div class="container">
           <div class="section-heading split-heading">
              <div>
                 <p class="eyebrow dark">Everything in one place</p>
                 <h2>Your journey, seamlessly connected.</h2>
              </div>
              <p>One thoughtful team for every moving part, from comparing the right fares to making sure a car is waiting when you land.</p>
           </div>
           <div class="services-grid">
              <article class="service-card service-featured">
                 <div class="service-number">01</div>
                 <i data-lucide="plane" aria-hidden="true"></i>
                 <h3>Flights</h3>
                 <p>Smart routes, flexible options and personal support before you fly.</p>
                 <a href="#plan" aria-label="Plan a flight">Plan a flight <i data-lucide="arrow-right" aria-hidden="true"></i></a>
              </article>
              <article class="service-card">
                 <div class="service-number">02</div>
                 <i data-lucide="hotel" aria-hidden="true"></i>
                 <h3>Hotels</h3>
                 <p>Handpicked stays that fit your style, priorities and budget.</p>
                 <a href="#plan" aria-label="Find a hotel">Find a stay <i data-lucide="arrow-right" aria-hidden="true"></i></a>
              </article>
              <article class="service-card">
                 <div class="service-number">03</div>
                 <i data-lucide="car-front" aria-hidden="true"></i>
                 <h3>Transfers</h3>
                 <p>Reliable airport pickups and private transport wherever you arrive.</p>
                 <a href="#plan" aria-label="Arrange a transfer">Arrange a ride <i data-lucide="arrow-right" aria-hidden="true"></i></a>
              </article>
              <article class="service-card">
                 <div class="service-number">04</div>
                 <i data-lucide="book-open-check" aria-hidden="true"></i>
                 <h3>Visa assistance</h3>
                 <p>Clear document guidance and application support at every step.</p>
                 <a href="#plan" aria-label="Ask about visa assistance">Ask about a visa <i data-lucide="arrow-right" aria-hidden="true"></i></a>
              </article>
           </div>
        </div>
     </section>

     <section class="why section" id="why-us">
        <div class="container why-layout">
           <div class="why-visual">
              <img src="<?= base_url() ?>assets/uploads/images/hero-travel.png" alt="A premium seaplane journey over clear blue water">
              <div class="visual-note"><strong>One conversation.</strong><span>A complete journey.</span></div>
           </div>
           <div class="why-copy">
              <p class="eyebrow dark">Travel feels better this way</p>
              <h2>A real person behind every plan.</h2>
              <p class="lead">Online booking gives you options. We give you clarity, continuity and someone to call when plans change.</p>
              <div class="benefit-list">
                 <div><span>01</span>
                    <div>
                       <h3>Made around you</h3>
                       <p>Recommendations shaped by your dates, pace, preferences and budget.</p>
                    </div>
                 </div>
                 <div><span>02</span>
                    <div>
                       <h3>Details taken care of</h3>
                       <p>Flights, stays, transfers and documentation coordinated as one journey.</p>
                    </div>
                 </div>
                 <div><span>03</span>
                    <div>
                       <h3>Support that travels with you</h3>
                       <p>Direct help before departure and while you are away.</p>
                    </div>
                 </div>
              </div>
           </div>
        </div>
     </section>

     <section class="process section" id="process">
        <div class="container">
           <div class="section-heading centered">
              <p class="eyebrow dark">Simple from the start</p>
              <h2>From idea to itinerary.</h2>
           </div>
           <div class="process-grid">
              <article>
                 <div class="process-icon"><i data-lucide="messages-square" aria-hidden="true"></i></div><span>Step 1</span>
                 <h3>Tell us what you imagine</h3>
                 <p>Share your destination, dates and the kind of trip you want.</p>
              </article>
              <article>
                 <div class="process-icon"><i data-lucide="route" aria-hidden="true"></i></div><span>Step 2</span>
                 <h3>We shape the details</h3>
                 <p>We bring the best-fit flights, stays and services into one clear plan.</p>
              </article>
              <article>
                 <div class="process-icon"><i data-lucide="luggage" aria-hidden="true"></i></div><span>Step 3</span>
                 <h3>You travel with confidence</h3>
                 <p>Confirm your trip and keep our team within reach throughout.</p>
              </article>
           </div>
        </div>
     </section>

     <section class="planner" id="plan">
        <div class="container planner-layout">
           <div class="planner-copy">
              <p class="eyebrow">Your next journey starts here</p>
              <h2>Where would you like to go?</h2>
              <p>Tell us a little about your trip. We’ll receive your enquiry by email and get back to you with the next steps.</p>
              <div class="contact-quick"><i data-lucide="clock-3" aria-hidden="true"></i><span><strong>Quick, personal response</strong>Directly from our Karachi team</span></div>
           </div>
           
           <form class="trip-form" id="trip-form" action="https://formsubmit.co/classicjourneys.pk@gmail.com" method="post" data-email-endpoint="https://formsubmit.co/ajax/classicjourneys.pk@gmail.com" aria-describedby="form-note form-status">
              <input type="hidden" name="_subject" value="New trip enquiry | Classic Journeys">
              <input type="hidden" name="_template" value="table">
              <input type="hidden" name="selected_package" id="selected-package" value="">

              <div class="package-selection" id="package-selection" hidden>
                 <div><span>Your selected package</span><strong id="selected-package-label"></strong></div>
                 <button type="button" id="clear-package" aria-label="Remove selected package">Remove</button>
              </div>

              <div class="form-honeypot" aria-hidden="true">
                 <label for="company-website">Leave this field empty</label>
                 <input id="company-website" type="text" name="_honey" tabindex="-1" autocomplete="off">
              </div>

              <div class="field">
                 <label for="name">Full Name</label>
                 <input id="name" name="name" type="text" autocomplete="name" maxlength="100" placeholder="e.g. Ayesha Khan">
              </div>

              <div class="form-row">
                 <div class="field">
                    <label for="email">Your Email</label>
                    <input id="email" name="email" type="email" autocomplete="email" maxlength="254" placeholder="you@example.com">
                 </div>
                 <div class="field">
                    <label for="phone">Phone Number</label>
                    <input id="phone" name="phone" type="tel" autocomplete="tel" maxlength="40" placeholder="e.g. +92 300 1234567">
                 </div>
              </div>

              <div class="field">
                 <label for="date">Travel date</label>
                 <input id="date" name="date" type="text" placeholder="Expected travel date">
              </div>

              <div class="field">
                 <label for="travellers">Travellers</label>
                 <input id="travellers" name="travellers" type="text" maxlength="160" placeholder="How many people are traveling?">
              </div>

              <div class="field">
                 <label for="destination">Destination</label>
                 <input id="destination" name="destination" type="text" maxlength="160" placeholder="Where are you thinking?">
              </div>

              <!-- <div class="field"><label for="service">Service</label><select id="service" name="service">
                    <option>Complete trip planning</option>
                    <option>Flights</option>
                    <option>Hotels</option>
                    <option>Transfers</option>
                    <option>Visa assistance</option>
                 </select>
               </div> -->
              <div class="field"><label for="notes">What can we help with?</label><textarea id="notes" name="notes" rows="3" maxlength="3000" placeholder="Flights, hotel, visa, or the complete trip..."></textarea></div>
              <button class="button form-submit" type="submit"><span data-submit-label>Send enquiry</span><i data-lucide="mail" aria-hidden="true"></i></button>
              <p class="form-status" id="form-status" role="status" aria-live="polite" aria-atomic="true" tabindex="-1"></p>
              <p class="form-note" id="form-note">We use your details to respond to your enquiry. This request is not a confirmed booking.</p>
           </form>
        </div>
     </section>

     <section class="contact section" id="contact">
        <div class="container contact-layout">
           <div>
              <p class="eyebrow dark">Visit or get in touch</p>
              <h2>Let’s talk travel.</h2>
           </div>
           <div class="contact-links">
              <a href="tel:+923302859784"><i data-lucide="phone" aria-hidden="true"></i><span>Call us<strong>+92 330 2859784</strong></span></a>
              <a href="mailto:classicjourneys.pk@gmail.com"><i data-lucide="mail" aria-hidden="true"></i><span>Email us<strong>classicjourneys.pk@gmail.com</strong></span></a>
              <a href="https://maps.google.com/?q=Classic+Journeys+Indigo+Business+Center+Karachi" target="_blank" rel="noopener"><i data-lucide="map-pin" aria-hidden="true"></i><span>Visit us<strong>Suite 403, Indigo Business Center, Bahadurabad, Karachi</strong></span></a>
           </div>
        </div>
     </section>
  </main>

  <section class="contactus secPadding">
     <div class="container">
        <div class="row">
           <div class="col-lg-6 col-md-8">
              <div class="contact-form wow fadeInLeft" style="visibility: visible; animation-name: fadeInLeft;">
               
                 <form method="POST" id="contact_us" action="javascript:;"> 
                    <div class="input-type">
                       <input type="text" id="fullname" name="inquiry_fullname" placeholder="Name">
                    </div>

                    <div class="input-type">
                       <input type="email" id="email" name="inquiry_email" placeholder="Email">
                    </div> 

                    <div class="input-type">
                       <textarea id="about" name="inquiry_about" cols="20" rows="5" placeholder="message"></textarea>
                    </div>

                    <button type="submit" class="btn-1">Send Now</button>
                 </form>

                 <h2>Contact Us</h2>
              </div>
           </div>
        </div>
     </div>
  </section>

  <script>
     $(document).ready(function() {
        $("#contact_us").submit(function() {

           var fullname = $("#fullname").val();
           var email = $("#email").val();
           var message = $("#about").val();

           // console.log(firstname);
           if (fullname == '') {
              AdminToastr.error("Name Required");
              return false;
           } else if (email == '') {
              AdminToastr.error("Email Required");
              return false;
           } else if (message == '') {
              AdminToastr.error("Inquiry Message Required");
              return false;
           } else if (fullname != '' && email != '' && message != '') {

              var formData = $('#contact_us').serialize();

              $.ajax({
                 method: 'POST',
                 url: '<?= base_url() ?>inquirySubmit',
                 data: formData,
                 dataType: "json",

                 success: function(response) {

                    // console.log(firstname);

                    if (response.status == 0) {

                       AdminToastr.error(response.txt, 'Error');
                       return false

                    } else {
                       AdminToastr.success(response.txt, 'Success');
                       $('#contact_us')[0].reset()

                    }

                    setTimeout(function() {
                       // location.reload();
                    }, 1000);
                 }
              });
           }
        });
     });
  </script>