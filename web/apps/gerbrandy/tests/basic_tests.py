# encoding=utf-8
#
# copyright Gerbrandy SRL
# www.gerbrandy.com
# 2015-...
#

from django.contrib.auth.models import User
from django.utils.translation import trans_real
from django_webtest import WebTest

from gerbrandy import models
from gerbrandy.utils import get_page


class BaseTestCase(WebTest):
    """
    """
    longMessage = True

    def setUp(self):
        trans_real.activate('en')

        # adding these pages in setup, as re-creating the fixture test.json is too much hassle
        self.add_page('home')
        self.add_page('web')
        self.add_page('data')
        self.add_page('digitisation')

        home_page = get_page('home')
        home_page.title = 'Homepage Title'

        self.add_page('portfolioitem1', title="Portfolio1", tags=['portfolio'])

        self.superuser = self.create_superuser()

    def add_page(self, slug, title=None, content=None, tags=[]):
        page = models.Page(slug=slug)
        if not title:
            title = slug
        page.title = title
        if content:
            page.content = content
        page.save()
        for tagname in tags:
            tag = self.add_tag(tagname)
            page.tags.add(tag)
        page.save()
        return page

    def add_tag(self, tagname):
        tag = models.Tag(name=tagname)
        tag.save()
        return tag

    def create_superuser(self):
        """
        Create a superuser names 'admin'
        """
        self._username = "admin"
        self._password = "admin"
        args = (self._username, "example@example.com", self._password)
        try:
            self._user = User.objects.get(username='admin')
        except User.DoesNotExist:
            self._user = User.objects.create_superuser(*args)
        return self._user

    def tearDown(self):
        trans_real.deactivate()

    def assert_description_and_content_on_page(self, slug):
        # add a page, test if description and content arrive at the page, and also are updated when the page is

        self.add_page(slug)
        page = models.Page.objects.get(slug=slug)
        page.description = 'description_en1'
        page.content_en = 'content_en1'
        page.save()
        response = self.app.get('/{}/'.format(slug))
        self.assertEqual(response.context['page'].description, 'description_en1')
        self.assertContains(response, 'description_en1')
        self.assertContains(response, 'content_en1')

        page.description = 'description_en2'
        page.content_en = 'content_en2'
        page.save()
        response = self.app.get('/{}/'.format(slug))
        self.assertEqual(response.context['page'].description, 'description_en2', msg='.. for slug {}'.format(slug))
        self.assertContains(response, 'description_en2')
        self.assertContains(response, 'content_en2')
