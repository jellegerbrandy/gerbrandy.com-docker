import logging

from django.conf.urls import include, patterns, url
from django.conf import settings
from django.contrib.auth import views as auth_views
from django.http import Http404
from django.core import urlresolvers

from gerbrandy import views

# Uncomment the next two lines to enable the admin:
from django.contrib import admin
admin.autodiscover()

urlpatterns = patterns('',
    #
    (r'^grappelli/', include('grappelli.urls')),  # grappelli URLS
    (r'^admin/', include(admin.site.urls)),
    (r'^tinymce/', include('tinymce.urls')),
    )


if settings.DEBUG:
    urlpatterns += patterns('',
        (r'^media/(?P<path>.*)$', 'django.views.static.serve', {'document_root': settings.MEDIA_ROOT}),
    )

urlpatterns += patterns('',
    url(r'^$', views.Home.as_view(), name="home"),
    url(r'^/$', views.Home.as_view(), name="home"),
    url(r'^informativa-cookies', views.Page.as_view(template_name='pages/informativa-cookies.html'), name='informativa-cookies'),
    url(r'^informativa-privacy', views.Page.as_view(template_name='pages/informativa-privacy.html'), name='informativa-privacy'),
    url(r'^(?P<path>.*)/$', views.Page.as_view(), name='page'),
    url(r'^robots.txt$', views.robots_txt, name='robots_txt'),
    url(r'^sitemap.xml$', views.sitemap_xml, name='sitemap_xml'),
)


handler404 = views.redirects_from_old_site
