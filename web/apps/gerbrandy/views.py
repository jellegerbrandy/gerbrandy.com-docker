#
# copyright Gerbrandy SRL
# www.gerbrandy.com
# 2015
#

import os
import logging
from textwrap import dedent

from django.conf import settings
from django.http import Http404, HttpResponse, HttpResponsePermanentRedirect
from django.core import urlresolvers
from django.views.generic import TemplateView
from django.views.defaults import page_not_found
from gerbrandy.utils import get_page

import models

logger = logging.getLogger(__name__)

SECTIONS = [
    'home',
    'about-us',
    'portfolio',
    'contact',
]


class Page(TemplateView):
    """Base class for all pages on the site"""
    slug = None
    readmore_buttons = True  # if the text is very long, hide extra paragrapsh behing 'read more' buttons

    def dispatch(self, *args, **kwargs):
        self._set_path_and_page(*args, **kwargs)
        return super(Page, self).dispatch(*args, **kwargs)

    def _set_path_and_page(self, *args, **kwargs):
        self._kwargs = kwargs
        self.path = kwargs.get('path', None)
        try:
            self.page = self.get_page(self.path)
        except Http404:
            raise

    @property
    def template_name(self):
        # if we have a template of the currently requested path, we use that
        # instead of the standard 'page.html'
        if hasattr(self, 'kwargs'):
            path = self.kwargs.get('path', '')
        else:
            path = None
        if path:
            template_name = '%s.html' % path
        if self.slug:
            template_name = '%s.html' % self.slug
        template_dir = os.path.join(os.path.dirname(__file__), 'templates')
        template_fullpath = os.path.join(template_dir, 'pages', template_name)
        if os.path.exists(template_fullpath):
            return os.path.join('pages', template_name)

        # if we did not find a custom template, we return the standard one
        if getattr(self, '_template_name', None):
            return self._template_name
        return 'page.html'

    def get_page(self, path=None):
        """try to find a BasicPage object with a slug corresponding to path or self.slug"""
        if path:
            slug = path
        else:
            slug = self.slug
        if slug:
            return get_page(slug)

    def get_pages(self, tag=None):
        pages = models.Page.objects
        if tag:
            pages = pages.filter(tags__name=tag)
        return pages.all()

    def get_context_data(self, path=None, **kwargs):
        page = self.get_page(path)
        sections = [get_page(slug, raise_404=False) for slug in SECTIONS]

        portfolio_pages = self.get_pages(tag='portfolio')
        service_pages = self.get_pages(tag='service')
        partner_pages = self.get_pages(tag='partner')

        context = {
            'path': path,
            'page': page,
            'sections': sections,
            'portfolio_pages': portfolio_pages,
            'partner_pages': partner_pages,
            'service_pages': service_pages,
            'home_page': get_page('home'),
            'page_web': get_page('web'),
            'page_data': get_page('data'),
            'page_digitisation': get_page('digitisation'),
            'admin_link': admin_link(page),
            'google_analytics_id': getattr(settings, 'GOOGLE_ANALYTICS_ID', None),
            'home_prefix': '..',
            'request': self.request,
        }
        return context


def admin_link(page):
    if page:
        return urlresolvers.reverse('admin:gerbrandy_%s_change' % page._meta.module_name, args=[page.pk])

class Home(Page):
    slug = 'home'
    template_name = 'index.html'

    def get_context_data(self):
        context = Page.get_context_data(self)
        context['home_prefix'] = ''
        return context


def robots_txt(request):
#     host_url = 'http://{SERVER_NAME}'.format(SERVER_NAME=request.environ['SERVER_NAME'])
    host_url = 'http://{host}'.format(host=request.get_host())

    # only allow if DEBUG is False
    if settings.DEBUG:
        content = dedent("""\
            User-agent: *
            Disallow: /
            """.format(host_url=host_url))

    else:
        content = dedent("""\
            User-agent: *
            Disallow: /admin/
            Disallow: /static/
            Sitemap: {host_url}/sitemap.xml
            """.format(host_url=host_url))
    return HttpResponse(content, content_type='text/plain')


def sitemap_xml(request):
#     host_url = 'http://{SERVER_NAME}'.format(SERVER_NAME=request.environ['SERVER_NAME'])
    host_url = 'http://{host}'.format(host=request.get_host())
    content = dedent("""\
        <?xml version="1.0" encoding="UTF-8"?>
        <urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
            xmlns:xhtml="http://www.w3.org/1999/xhtml"
            >
        """.format(host_url=host_url))

    def url_code(slug, host_url=host_url):
        slug = slug.strip('/')
        if slug:
            slug = '/' + slug
        content = dedent("""\
            <url>
                <loc>{host_url}{slug}/</loc>
                <xhtml:link
                    rel="alternate"
                    hreflang="it"
                    href="{host_url}/it{slug}/" />
                <xhtml:link
                    rel="alternate"
                    hreflang="en"
                    href="{host_url}{slug}/" />

            </url>
            """.format(slug=slug, host_url=host_url))
        return content
    content += url_code('')
    for page in models.Page.objects.filter(tags__name='portfolio').all():
        content += url_code(page.slug)
    content += '</urlset>'
    return HttpResponse(content, content_type='application/xml')


class ErrorView(TemplateView):
    def dispatch(self, *args, **kwargs):
        def raise_404(error):
                response = HttpResponse('Error: ' + unicode(error))
                response.status_code = 404
                return response
#         return raise_404('ConflictError')
        return raise_404('This exception is raised intentionally, for debugging purposes')


def redirects_from_old_site(request):
    RULES = {
        '/company/data': '/',
        '/company/digitization': '/',
        '/company/web-sites': '/',
        '/company/company/software-and-methodology': '/',
        '/portfolio': '/#portfolio',
        '/portfolio/dottcom': '/dottcom/',
        '/portfolio/bioport': '/bioport/',
        '/portfolio/page-browser': '/pagebrowser/',
        '/portfolio/asp': '/asp-piemonte/',
        '/portfolio/gf': '/provincial-finances/',
        '/portfolio/das': '/dutch-asiatic-shipping/',
        '/portfolio/dizionario-biografico-di-gelderland': '/biographic-dictionary-of-gelderla/',
        '/portfolio/biodes': '/',
        '/portfolio/rijmkroniek': '/',
        '/portfolio/oorlogsgetroffenen': '/onderzoeksgids-oorlogsgetroffenen/',
        '/portfolio/wvo': '/',
        '/portfolio/gg-it': '/',
        '/portfolio/archangel': '/',
        '/search_form': '/',
    }

    logger.error('LADIDA')
    path = request.path
#     active_language = 'en'
    for lang_prefix in ['en', 'it', 'nl']:
        if path.startswith('/{lang_prefix}/'.format(lang_prefix=lang_prefix)):
            path = path[len('/{lang_prefix}'.format(lang_prefix=lang_prefix)):]
#             active_language = lang_prefix
    if path.endswith('/'):
        path = path[:-1]
    if path in RULES:
        return HttpResponsePermanentRedirect(RULES[path])
    if path.startswith('/science/papers/'):
        return HttpResponsePermanentRedirect('/user_media' + path)
    return page_not_found(request)
