{#
  Contact Section
  Contact form with optional store contact info (phone, email, address, etc.).
#}
{% set has_contact_info = store.whatsapp or store.phone or store.email or store.address or store.blog or store.contact_intro %}
{% set is_order_cancellation_without_id = params.order_cancellation_without_id == 'true' %}

{# Layout settings #}
{% set page_width = section.settings.section_width | default('page') == 'page' %}
{% set vertical_padding = section.settings.vertical_padding | default(0) %}
{% set horizontal_padding = page_width ? 0 : section.settings.horizontal_padding %}


<div
  class="contact-form-section"
  data-store="contact-form"
  style="padding: {{ vertical_padding }}px {{ horizontal_padding }}px;"
>
  {% if page_width %}
    <div class="container">
  {% endif %}
    <div class="d-grid grid-md-2">

      {% if has_contact_info and not is_order_cancellation %}
        <div class="contact-info-container">
          {% if store.contact_intro %}
            <p class="contact-intro">{{ store.contact_intro }}</p>
          {% endif %}
          <ul class="list list-unstyled">
            {% set list_classes = 'contact-info-item' %}
            {% set list_with_icons_classes = 'd-flex align-items-center' %}
            {% set icon_classes = 'contact-info-icon icon-inline' %}
            {% if store.whatsapp %}
              <li class="{{ list_classes }} {{ list_with_icons_classes }}">
                <a href="{{ store.whatsapp }}">
                  <svg class="{{ icon_classes }}"><use xlink:href="#whatsapp"/></svg>
                  {{ store.whatsapp | trim('https://wa.me/') }}
                </a>
              </li>
            {% endif %}
            {% if store.phone %}
              <li class="{{ list_classes }} {{ list_with_icons_classes }}">
                <a href="tel:{{ store.phone }}">
                  <svg class="{{ icon_classes }}"><use xlink:href="#phone"/></svg>
                  {{ store.phone }}
                </a>
              </li>
            {% endif %}
            {% if store.email %}
              <li class="{{ list_classes }} {{ list_with_icons_classes }}">
                <a href="mailto:{{ store.email }}">
                  <svg class="{{ icon_classes }}"><use xlink:href="#email"/></svg>
                  {{ store.email }}
                </a>
              </li>
            {% endif %}
            {% if store.address and not is_order_cancellation %}
              <li class="{{ list_classes }} {{ list_with_icons_classes }}">
                <svg class="{{ icon_classes }}"><use xlink:href="#location"/></svg>
                {{ store.address }}
              </li>
            {% endif %}
            {% if store.blog %}
              <li class="{{ list_classes }} {{ list_with_icons_classes }}">
                <a target="_blank" rel="noopener noreferrer" href="{{ store.blog }}">
                  <svg class="{{ icon_classes }}"><use xlink:href="#comments"/></svg>
                  {{ 'footer.visit_blog' | t }}
                </a>
              </li>
            {% endif %}
          </ul>
        </div>
      {% endif %}

      {% if is_order_cancellation %}
        <div class="contact-info-container">
          <div class="contact-cancellation-disclaimer">
            <p data-component="order-cancellation-disclaimer">{{ 'contact.cancellation_disclaimer' | t }}</p>
            <a class="btn-link" href="{{ status_page_url_regret }}"><strong>{{ 'contact.view_purchase_detail' | t }}</strong></a>
          </div>
          {% if has_contact_info %}
            <h5 class="contact-other-problems">{{ 'contact.other_purchase_problems' | t }}</h5>
            <div class="contact-divider divider"></div>
            {% if store.contact_intro %}
              <p class="contact-cancellation-intro">{{ store.contact_intro }}</p>
            {% endif %}
            {% include "snippets/social/contact-links.tpl" with {btn_link: true} %}
          {% endif %}
        </div>
      {% endif %}

      <div class="contact-form-container">
        {% if product %}
          <div class="contact-product-card">
            <div>
              {% include 'snippets/image.tpl' with {
                image_src: product.featured_image,
                product_image: true,
                image_lazy_js: true,
                image_classes: 'img-fluid fade-in',
                image_alt: product.name,
                image_thumbs: ['thumb', 'small'],
              } %}
            </div>
            <div class="contact-product-info">
              <p><span class="contact-product-kicker"><span class="altar-es">Estás consultando por</span><span class="altar-en">You're asking about</span></span> {{ product.name | a_tag(product.url) }}</p>
            </div>
          </div>
        {% endif %}

        {% if contact %}
          {% if contact.success %}
            {% if is_order_cancellation %}
              <div class="alert alert-success altar-contact-sent" data-component="order-cancellation-success-message">
                <strong class="altar-contact-sent__title"><span class="altar-es">¡Tu pedido de cancelación fue enviado!</span><span class="altar-en">Your cancellation request was sent!</span></strong>
                <p class="contact-success-followup"><span class="altar-es">Vamos a ponernos en contacto con vos apenas veamos tu mensaje.</span><span class="altar-en">We'll get in touch as soon as we see your message.</span></p>
                <span class="altar-contact-sent__code"><span class="altar-es">Tu código de trámite es</span><span class="altar-en">Your request code is</span> #{{ last_order_id }}</span>
              </div>
              <a class="altar-page-link" href="{{ store.products_url }}"><span class="altar-es">Volver a la colección</span><span class="altar-en">Back to the collection</span></a>
            {% else %}
              {# Figma «Contacto · Enviado (formulario simple)» 1130:22971 / 1130:23008: the box, then back to the collection. #}
              <div class="alert alert-success altar-contact-sent" data-component="contact-success-message">
                <strong class="altar-contact-sent__title"><span class="altar-es">¡Gracias! Tu mensaje fue enviado</span><span class="altar-en">Thank you! Your message was sent</span></strong>
                <p class="contact-success-followup"><span class="altar-es">Te respondemos a la brevedad.</span><span class="altar-en">We’ll get back to you soon.</span></p>
              </div>
              <a class="altar-page-link" href="{{ store.products_url }}"><span class="altar-es">Volver a la colección</span><span class="altar-en">Back to the collection</span></a>
            {% endif %}
          {% else %}
            <div class="alert alert-danger">{{ 'contact.need_name_email' | t }}</div>
          {% endif %}
        {% endif %}

        {% if is_order_cancellation_without_id %}
          <p class="contact-disclaimer altar-page-lead" data-component="order-cancellation-disclaimer"><span class="altar-es">Si te arrepentiste de una compra, podés pedir la cancelación enviando este formulario <strong>con tu número de orden.</strong> Tenés como máximo hasta 10 días corridos desde que recibiste el producto.</span><span class="altar-en">If you changed your mind about a purchase, you can request its cancellation by sending this form <strong>with your order number.</strong> You have up to 10 calendar days from the day you received the product.</span></p>
        {% endif %}

        {% set altar_contact_sent = contact and contact.success %}
        {% if not altar_contact_sent %}
        {% set altar_send %}<span class="altar-es">Enviar</span><span class="altar-en">Send</span>{% endset %}
        {% set altar_l_name %}<span class="altar-es">Nombre</span><span class="altar-en">Name</span>{% endset %}
        {% set altar_l_email %}Email{% endset %}
        {% set altar_l_phone %}<span class="altar-es">Teléfono</span><span class="altar-en">Phone</span>{% endset %}
        {% set altar_l_message %}<span class="altar-es">Mensaje</span><span class="altar-en">Message</span>{% endset %}
        {% embed "snippets/forms/form.tpl" with{form_id: 'contact-form', form_custom_class: 'js-winnie-pooh-form altar-contact-form', form_action: '/winnie-pooh', submit_custom_class: 'btn-block', submit_name: 'contact', submit_text: 'general.send' | t, submit_html: altar_send, data_store: 'contact-form' } %}
          {% block form_body %}
            <div class="winnie-pooh hidden">
              <label for="winnie-pooh">{{ 'contact.do_not_fill' | t }}:</label>
              <input type="text" id="winnie-pooh" name="winnie-pooh">
            </div>
            <input type="hidden" value="{{ product.id }}" name="product"/>

            {% if is_order_cancellation or is_order_cancellation_without_id %}
              <input type="hidden" name="type" value="order_cancellation" />
            {% else %}
              <input type="hidden" name="type" value="contact" />
            {% endif %}

            {% embed "snippets/forms/form-input.tpl" with{input_for: 'name', type_text: true, input_autocomplete: 'name', input_name: 'name', input_id: 'name', input_label_text: altar_l_name, input_placeholder: 'contact.name_placeholder' | t, input_placeholder_en: 'e.g.: Jane Doe' } %}
            {% endembed %}

            {% embed "snippets/forms/form-input.tpl" with{input_for: 'email', type_email: true, input_autocomplete: 'email', input_required: true, input_name: 'email', input_id: 'email', input_label_text: altar_l_email, input_placeholder: 'contact.email_placeholder' | t, input_placeholder_en: 'e.g.: youremail@email.com' } %}
            {% endembed %}

            {% if not is_order_cancellation %}
              {% embed "snippets/forms/form-input.tpl" with{input_for: 'phone', type_tel: true, input_autocomplete: 'tel', input_name: 'phone', input_id: 'phone', input_label_text: altar_l_phone, input_placeholder: 'contact.phone_placeholder' | t, input_placeholder_en: 'e.g.: 1123445567' } %}
              {% endembed %}

              {% embed "snippets/forms/form-input.tpl" with{text_area: true, input_for: 'message', input_name: 'message', input_id: 'message', input_rows: '7', input_label_text: altar_l_message, input_placeholder: 'contact.message_placeholder' | t, input_placeholder_en: 'e.g.: Your message' } %}
              {% endembed %}
            {% endif %}
          {% endblock %}
        {% endembed %}

        {# Figma «Contacto» 750:1598: under a rule, direct contact — WhatsApp ↔ email, like Ingresar's link row. #}
        {% if not is_order_cancellation and not is_order_cancellation_without_id %}
          {% set altar_contact_whatsapp = section.settings.contact_whatsapp | default(store.whatsapp) | default('https://wa.me/541157991078') %}
          {% set altar_contact_mail = section.settings.contact_email | default('altarmundi@gmail.com') %}
          <hr class="altar-contact-rule">
          <p class="altar-contact-links">
            <a href="{{ altar_contact_whatsapp }}" target="_blank" rel="noopener noreferrer">WhatsApp</a>
            <a href="mailto:{{ altar_contact_mail }}">{{ altar_contact_mail }}</a>
          </p>
        {% endif %}
        {% endif %}
      </div>
    </div>
  {% if page_width %}
    </div>
  {% endif %}
</div>


{% schema %}
{
  "name": "t:names.contact_form",
  "class": "section section-main-contact",
  "static": true,
  "limit": 1,
  "presets": [{"name": "t:names.contact_form"}],
  "settings": [
    {
      "type": "header",
      "content": "Contacto directo (debajo del formulario)"
    },
    {
      "type": "setting",
      "setting_type": "text",
      "id": "contact_email",
      "label": "Email",
      "default": "altarmundi@gmail.com"
    },
    {
      "type": "setting",
      "setting_type": "url",
      "id": "contact_whatsapp",
      "label": "WhatsApp (ej. https://wa.me/5411…) · vacío = el del admin"
    },
    {
      "type": "header",
      "content": "t:names.design"
    },
    {
      "type": "setting",
      "setting_type": "radio",
      "id": "section_width",
      "label": "t:settings.section_width",
      "options": [
        { "value": "page", "label": "t:options.page" },
        { "value": "full", "label": "t:options.full" }
      ],
      "default": "page"
    },
    {
      "type": "setting",
      "setting_type": "range",
      "id": "vertical_padding",
      "label": "t:settings.vertical_padding",
      "min": 0,
      "max": 120,
      "step": 4,
      "unit": "px",
      "default": 0,
      "icon": "vertical_padding"
    },
    {
      "type": "setting",
      "setting_type": "range",
      "id": "horizontal_padding",
      "label": "t:settings.horizontal_padding",
      "min": 0,
      "max": 120,
      "step": 4,
      "unit": "px",
      "default": 32,
      "icon": "horizontal_padding",
      "disabled_if": "{{ section.settings.section_width == 'page' }}"
    }
  ],
  "enabled_on": {
    "page_templates": ["contact"]
  }
}
{% endschema %}
